import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefs {
  /// ArticleModel -> toMap -> jsonEncode -> String

  //// setString

  Future<void> setString(String key, String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, value);
  }

  /// getString
  Future<String?> getString(String key) async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getString(key);
  }

  /// set ListofString
  Future<void> setListString(String key, List<String> value) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setStringList(key, value);
  }

  /// get ListofString
  Future<List<String>?> getListString(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(key);
  }
}
