import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/custom_word.dart';
import '../services/custom_words_storage.dart';

final customWordsProvider =
StateNotifierProvider<CustomWordsNotifier, List<CustomWord>>(
      (ref) => CustomWordsNotifier(),
);

class CustomWordsNotifier extends StateNotifier<List<CustomWord>> {
  final _storage = CustomWordsStorage();

  CustomWordsNotifier() : super([]) {
    _load();
  }

  Future<void> _load() async {
    final saved = await _storage.load();
    state = saved;
  }

  Future<void> add(String en, String pl) async {
    final newWord = CustomWord(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      en: en,
      pl: pl,
    );

    state = [...state, newWord];
    await _storage.save(state);
  }
}
