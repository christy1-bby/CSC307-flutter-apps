import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/split_record.dart';

/// Saves and loads the split history on the device (shared_preferences).
class HistoryService {
  static const String _key = 'split_history';

  static Future<List<SplitRecord>> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw == null) return [];
    final list = jsonDecode(raw) as List<dynamic>;
    return list
        .map((e) => SplitRecord.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  static Future<void> add(SplitRecord record) async {
    final records = await load();
    records.insert(0, record); // newest first
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _key,
      jsonEncode(records.map((e) => e.toJson()).toList()),
    );
  }

  static Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }
}
