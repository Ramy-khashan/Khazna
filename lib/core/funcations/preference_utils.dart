import 'package:shared_preferences/shared_preferences.dart';

class PreferenceUtils {
  static SharedPreferences? _prefsInstance;

  static Future<SharedPreferences> init() async {
    _prefsInstance ??= await SharedPreferences.getInstance();
    return _prefsInstance!;
  }

  Future<bool> setString(String key, String value) async {
    return await _prefsInstance!.setString(key, value);
  }

  String getString(String key, [String defaultValue = '']) {
    return _prefsInstance!.getString(key) ?? defaultValue;
  }

  Future<bool> clear(String key) async {
    return await _prefsInstance!.remove(key);
  }
}
