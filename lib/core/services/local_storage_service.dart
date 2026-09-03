import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  static SharedPreferences? _prefs;

  /// Initialize the SharedPreferences instance.
  /// This should be called before using the service, usually in main().
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  /// Check if the preferences have been initialized
  static bool get isInitialized => _prefs != null;

  /// Saves a string value.
  static Future<bool> setString(String key, String value) async {
    return await _prefs?.setString(key, value) ?? false;
  }

  /// Gets a string value.
  static String? getString(String key) {
    return _prefs?.getString(key);
  }

  /// Saves an integer value.
  static Future<bool> setInt(String key, int value) async {
    return await _prefs?.setInt(key, value) ?? false;
  }

  /// Gets an integer value.
  static int? getInt(String key) {
    return _prefs?.getInt(key);
  }

  /// Saves a boolean value.
  static Future<bool> setBool(String key, bool value) async {
    return await _prefs?.setBool(key, value) ?? false;
  }

  /// Gets a boolean value.
  static bool? getBool(String key) {
    return _prefs?.getBool(key);
  }

  /// Saves a double value.
  static Future<bool> setDouble(String key, double value) async {
    return await _prefs?.setDouble(key, value) ?? false;
  }

  /// Gets a double value.
  static double? getDouble(String key) {
    return _prefs?.getDouble(key);
  }

  /// Saves a list of strings.
  static Future<bool> setStringList(String key, List<String> value) async {
    return await _prefs?.setStringList(key, value) ?? false;
  }

  /// Gets a list of strings.
  static List<String>? getStringList(String key) {
    return _prefs?.getStringList(key);
  }

  /// Removes a value associated with a key.
  static Future<bool> remove(String key) async {
    return await _prefs?.remove(key) ?? false;
  }

  /// Clears all values.
  static Future<bool> clear() async {
    return await _prefs?.clear() ?? false;
  }

  /// Save daily food entries
  static Future<bool> saveDailyMeals(DateTime date, List<String> entriesJson) async {
    final dateKey = 'food_entries_${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
    return await setStringList(dateKey, entriesJson);
  }

  /// Load daily food entries
  static List<String> getDailyMeals(DateTime date) {
    final dateKey = 'food_entries_${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
    return getStringList(dateKey) ?? [];
  }
}
