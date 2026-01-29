import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/custom_word.dart';

class CustomWordsStorage {
  static const _key = 'custom_words';

  Future<List<CustomWord>> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw == null) return [];

    final list = jsonDecode(raw) as List;
    return list.map((e) => CustomWord.fromJson(e)).toList();
  }

  Future<void> save(List<CustomWord> words) async {
    final prefs = await SharedPreferences.getInstance();
    final data = jsonEncode(words.map((e) => e.toJson()).toList());
    await prefs.setString(_key, data);
  }
}
