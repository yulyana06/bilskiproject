import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/flashcard.dart';

final flashcardsProvider =
StateNotifierProvider<FlashcardsNotifier, List<Flashcard>>(
      (ref) => FlashcardsNotifier(),
);

class FlashcardsNotifier extends StateNotifier<List<Flashcard>> {
  static const _key = 'flashcards';

  FlashcardsNotifier() : super([]) {
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw != null) {
      final list = jsonDecode(raw) as List;
      state = list.map((e) => Flashcard.fromJson(e)).toList();
    }
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    final data = jsonEncode(state.map((e) => e.toJson()).toList());
    await prefs.setString(_key, data);
  }

  void addCard(String word, String translation) {
    state = [
      ...state,
      Flashcard(word: word, translation: translation),
    ];
    _save();
  }

  void toggleLearned(int index, bool learned) {
    final updated = [...state];
    updated[index] = updated[index].copyWith(learned: learned);
    state = updated;
    _save();
  }
}
