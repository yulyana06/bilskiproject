import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/learned_words_storage.dart';

final learnedWordsProvider =
StateNotifierProvider<LearnedWordsNotifier, Set<String>>(
      (ref) => LearnedWordsNotifier(),
);

class LearnedWordsNotifier extends StateNotifier<Set<String>> {
  final _storage = LearnedWordsStorage();

  LearnedWordsNotifier() : super({}) {
    _load();
  }

  Future<void> _load() async {
    final saved = await _storage.load();
    state = saved;
  }

  Future<void> toggle(String wordId) async {
    final newState = {...state};

    if (newState.contains(wordId)) {
      newState.remove(wordId);
    } else {
      newState.add(wordId);
    }

    state = newState;
    await _storage.save(state);
  }

  bool isLearned(String wordId) {
    return state.contains(wordId);
  }


  Future<void> addCustomWord(String en, String pl) async {

    final id = '${en}_$pl';

    final newState = {...state};
    newState.add(id);

    state = newState;
    await _storage.save(state);
  }
}
