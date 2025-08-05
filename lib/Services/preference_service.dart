import 'package:shared_preferences/shared_preferences.dart';

class PreferenceService {
  Future<void> saveData(String type, String key, dynamic value) async {
    final preferences = await SharedPreferences.getInstance();
    if (type == 'string') {
      preferences.setString(key, value);
    }

    if (type == 'int') {
      preferences.setInt(key, value);
    }

    if (type == 'double') {
      preferences.setDouble(key, value);
    }

    if (type == 'bool') {
      preferences.setBool(key, value);
    }
  }

  Future<dynamic> getData(String type, String key) async {
    final preferences = await SharedPreferences.getInstance();
    if (type == 'string') {
      return preferences.getString(key);
    }

    if (type == 'int') {
      return preferences.getInt(key);
    }

    if (type == 'double') {
      return preferences.getDouble(key);
    }

    if (type == 'bool') {
      return preferences.getBool(key);
    }
  }

  Future<void> deleteData(String key) async {
    final preferences = await SharedPreferences.getInstance();
    preferences.remove(key);
  }

  Future<void> removeAllData() async {
    final preferences = await SharedPreferences.getInstance();
    preferences.clear();
  }
}
