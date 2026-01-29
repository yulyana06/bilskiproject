import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/user_progress_storage.dart';

class UserProgress {
  final String name;
  final DateTime startDate;

  UserProgress(this.name, this.startDate);

  int get daysLearning =>
      DateTime.now().difference(startDate).inDays + 1;
}

final userProgressProvider =
StateNotifierProvider<UserProgressNotifier, UserProgress?>(
      (ref) => UserProgressNotifier(),
);

class UserProgressNotifier extends StateNotifier<UserProgress?> {
  final _storage = UserProgressStorage();

  UserProgressNotifier() : super(null) {
    _load();
  }

  Future<void> _load() async {
    final (name, date) = await _storage.load();
    if (name != null && date != null) {
      state = UserProgress(name, date);
    }
  }

  Future<void> save(String name, DateTime date) async {
    await _storage.save(name, date);
    state = UserProgress(name, date);
  }
}
