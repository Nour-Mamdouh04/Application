import 'package:shared_preferences/shared_preferences.dart';
import 'package:velora/core/local_storage/base_local_storage.dart';

class SharedPrefsLocalStorageImpl implements BaseLocalStorage {
  final SharedPreferences preferences;

  const SharedPrefsLocalStorageImpl({required this.preferences});

  @override
  Future<void> clear({Set<String>? allowList}) async {
    await preferences.clear();
  }

  @override
  Future<bool> containsKey(String key) async {
    return preferences.containsKey(key);
  }

  @override
  Future<Set<String>> getKeys({Set<String>? allowList}) async {
    return preferences.getKeys();
  }

  @override
  Future<Map<String, Object?>> getAll({Set<String>? allowList}) async {
    final keys = await getKeys(allowList: allowList);
    return Map.fromEntries(
      keys.map((key) => MapEntry(key, preferences.get(key))),
    );
  }

  @override
  Future<bool?> getBool(String key) async {
    return preferences.getBool(key);
  }

  @override
  Future<double?> getDouble(String key) async {
    return preferences.getDouble(key);
  }

  @override
  Future<int?> getInt(String key) async {
    return preferences.getInt(key);
  }

  @override
  Future<String?> getString(String key) async {
    return preferences.getString(key);
  }

  @override
  Future<List<String>?> getStringList(String key) async {
    return preferences.getStringList(key);
  }

  @override
  Future<void> remove(String key) async {
    await preferences.remove(key);
  }

  @override
  Future<void> setBool(String key, bool value) async {
    await preferences.setBool(key, value);
  }

  @override
  Future<void> setDouble(String key, double value) async {
    await preferences.setDouble(key, value);
  }

  @override
  Future<void> setInt(String key, int value) async {
    await preferences.setInt(key, value);
  }

  @override
  Future<void> setString(String key, String value) async {
    await preferences.setString(key, value);
  }

  @override
  Future<void> setStringList(String key, List<String> value) async {
    await preferences.setStringList(key, value);
  }
}