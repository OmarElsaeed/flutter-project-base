import 'package:hive_flutter/hive_flutter.dart';

/// Wraps Hive box access for CACHED STRUCTURED MODELS (storage-split rule).
///
/// `Hive.initFlutter()` runs once in `main.dart` (the "Hive init" boot step);
/// this service only opens/serves boxes, which is why it has [openBoxes] rather
/// than an `init` that re-initialises Hive.
///
/// NOTE: models are currently cached as JSON maps rather than typed `@HiveType`
/// adapters, to keep the scaffold simple. When a feature needs a typed adapter,
/// generate it with `hive_generator` and register it inside [openBoxes].
class HiveService {
  const HiveService();

  static const String userCacheBox = 'user_cache';

  Future<void> openBoxes() async {
    // Hive.registerAdapter(MyModelAdapter()); // <- register generated adapters here.
    await Hive.openBox<dynamic>(userCacheBox);
  }

  Future<void> put(String boxName, String key, Object? value) async {
    final box = Hive.isBoxOpen(boxName)
        ? Hive.box<dynamic>(boxName)
        : await Hive.openBox<dynamic>(boxName);
    await box.put(key, value);
  }

  T? read<T>(String boxName, String key) {
    if (!Hive.isBoxOpen(boxName)) return null;
    return Hive.box<dynamic>(boxName).get(key) as T?;
  }

  Future<void> clear(String boxName) async {
    if (Hive.isBoxOpen(boxName)) await Hive.box<dynamic>(boxName).clear();
  }
}
