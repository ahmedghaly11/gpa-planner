import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class LocalStore {
  static const String _recordKey = 'gpa_planner_academic_record';

  static Future<bool> saveRecord(Map<String, dynamic> record) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.setString(_recordKey, jsonEncode(record));
  }

  static Future<Map<String, dynamic>?> loadRecord() async {
    final prefs = await SharedPreferences.getInstance();
    final savedData = prefs.getString(_recordKey);

    if (savedData == null) return null;

    try {
      final decoded = jsonDecode(savedData);
      return Map<String, dynamic>.from(decoded);
    } catch (_) {
      return null;
    }
  }

  static Future<bool> deleteRecord() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.remove(_recordKey);
  }
}
