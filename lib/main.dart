import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app.dart';
import 'core/brand/brands.dart';
import 'core/env/env.dart';
import 'core/supabase/supabase_client.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final missing = Env.missing;
  if (missing.isNotEmpty) {
    runApp(EnvErrorApp(missing: missing));
    return;
  }

  await initSupabase(activeBrand);

  runApp(const ProviderScope(child: ControlCenterApp()));
}
