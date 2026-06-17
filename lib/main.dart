import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'app.dart';
import 'core/di/injection.dart';

/// Boot sequence (order matters):
/// 1. ensure the Flutter binding is ready (needed before any plugin call),
/// 2. initialise Hive,
/// 3. build the dependency graph (opens boxes, reads prefs, wires features),
/// 4. run the app.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await configureDependencies();
  runApp(App());
}
