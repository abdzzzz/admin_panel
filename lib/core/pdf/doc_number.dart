/// توليد رقم مستند بصيغة "TG-Q-2026-0001" / "FK-INV-2026-0042".
/// الترقيم التسلسلي الفعلي سيأتي من company_settings في Supabase لاحقًا.
String formatDocNumber(String prefix, int year, int sequence) =>
    '$prefix-$year-${sequence.toString().padLeft(4, '0')}';
