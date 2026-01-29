import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/word.dart';

final wordsProvider = FutureProvider<List<Word>>((ref) async {
  await Future.delayed(const Duration(seconds: 1));

  return const [
    Word(id: '1', en: 'cat', pl: 'kot', isLearned: false),
    Word(id: '2', en: 'dog', pl: 'pies', isLearned: false),
    Word(id: '3', en: 'house', pl: 'dom', isLearned: false),
    Word(id: '4', en: 'school', pl: 'szkoła', isLearned: false),
    Word(id: '5', en: 'book', pl: 'książka', isLearned: false),
  ];
});
