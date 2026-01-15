import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/quiz_result.dart';

class StorageHelper {
  static const String historyKey = 'quiz_history';

  static Future<void> saveResult(QuizResult result) async {
    final prefs = await SharedPreferences.getInstance();
    final history = prefs.getStringList(historyKey) ?? [];

    history.add(jsonEncode(result.toJson()));
    await prefs.setStringList(historyKey, history);
  }

  static Future<List<QuizResult>> getHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final history = prefs.getStringList(historyKey) ?? [];

    return history
        .map((e) => QuizResult.fromJson(jsonDecode(e)))
        .toList();
  }
}
