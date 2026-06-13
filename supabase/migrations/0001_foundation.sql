-- Foundation schema — brand-agnostic.
-- يُطبَّق هذا الملف كما هو على Supabase instance كل شركة (TechGate وفكرة):
--   psql "$DB_URL" -f supabase/migrations/0001_foundation.sql
-- العزل بين الشركتين فيزيائي (قاعدتان منفصلتان) — لا يوجد company_id.

create type app_role as enum ('owner', 'admin', 'staff');

-- ملف المستخدم المرتبط بحساب المصادقة
create table public.profiles (
  id uuid primary key references auth.users (id) on delete cascade,
  full_name text not null default '',
  role app_role not null default 'staff',
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);

-- سجل واحد لبيانات الشركة (per-instance = per-brand)
create table public.company_settings (
  id smallint primary key default 1 check (id = 1),
  company_name_ar text,
  company_name_en text,
  phone text,
  address text,
  email text,
  tax_number text,
  default_currency text not null default 'LYD',
  quotation_seq int not null default 0,
  invoice_seq int not null default 0,
  updated_at timestamptz not null default now()
);

insert into public.company_settings (id) values (1);

-- إنشاء profile تلقائيًا عند تسجيل مستخدم جديد
create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer set search_path = public
as $$
begin
  insert into public.profiles (id, full_name)
  values (new.id, coalesce(new.raw_user_meta_data ->> 'full_name', ''));
  return new;
end;
$$;

create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function public.handle_new_user();

-- RLS
alter table public.profiles enable row level security;
alter table public.company_settings enable row level security;

create or replace function public.current_role()
returns app_role
language sql
security definer set search_path = public
stable
as $$
  select role from public.profiles where id = auth.uid();
$$;

-- profiles: المستخدم يقرأ ملفه، والإدارة تقرأ وتعدّل الكل
create policy "profiles_self_read" on public.profiles
  for select using (id = auth.uid());

create policy "profiles_admin_all" on public.profiles
  for all using (public.current_role() in ('owner', 'admin'));

-- company_settings: قراءة لأي مستخدم مسجّل، تعديل للإدارة فقط
create policy "company_settings_read" on public.company_settings
  for select using (auth.uid() is not null);

create policy "company_settings_admin_write" on public.company_settings
  for update using (public.current_role() in ('owner', 'admin'));
