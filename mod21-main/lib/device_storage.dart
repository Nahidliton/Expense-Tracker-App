import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class DeviceStorage {
  static const String _appDataKey = 'smart_expense_tracker_app_data';
  static const String _themeModeKey = 'smart_expense_tracker_theme_mode';

  Future<void> _writeQueue = Future<void>.value();

  Future<Map<String, dynamic>?> loadAppData() async {
    final preferences = await SharedPreferences.getInstance();
    final jsonData = preferences.getString(_appDataKey);
    if (jsonData == null) return null;

    final decoded = jsonDecode(jsonData);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('Stored app data has an invalid format');
    }
    return decoded;
  }

  Future<void> saveAppData(Map<String, dynamic> data) {
    final jsonData = jsonEncode(data);
    _writeQueue = _writeQueue.then((_) async {
      final preferences = await SharedPreferences.getInstance();
      final saved = await preferences.setString(_appDataKey, jsonData);
      if (!saved) {
        throw Exception('The device could not save app data');
      }
    });
    return _writeQueue;
  }

  Future<bool?> loadDarkMode() async {
    final preferences = await SharedPreferences.getInstance();
    return preferences.getBool(_themeModeKey);
  }

  Future<void> saveDarkMode(bool isDarkMode) {
    _writeQueue = _writeQueue.then((_) async {
      final preferences = await SharedPreferences.getInstance();
      final saved = await preferences.setBool(_themeModeKey, isDarkMode);
      if (!saved) {
        throw Exception('The device could not save theme preference');
      }
    });
    return _writeQueue;
  }
}
