import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_mlkit_translation/google_mlkit_translation.dart';

import '../providers/words_provider.dart';
import '../providers/learned_words_provider.dart';
import '../providers/custom_words_provider.dart';
import '../models/word.dart';

class FlashcardsScreen extends ConsumerStatefulWidget {
  const FlashcardsScreen({super.key});

  @override
  ConsumerState<FlashcardsScreen> createState() =>
      _FlashcardsScreenState();
}

class _FlashcardsScreenState
    extends ConsumerState<FlashcardsScreen> {
  final wordController = TextEditingController();
  final translationController = TextEditingController();

  late final OnDeviceTranslator _translator;

  @override
  void initState() {
    super.initState();
    _translator = OnDeviceTranslator(
      sourceLanguage: TranslateLanguage.english,
      targetLanguage: TranslateLanguage.polish,
    );
  }

  @override
  void dispose() {
    _translator.close();
    wordController.dispose();
    translationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final wordsAsync = ref.watch(wordsProvider);
    final learned = ref.watch(learnedWordsProvider);
    final learnedNotifier =
    ref.read(learnedWordsProvider.notifier);

    final customWords = ref.watch(customWordsProvider);
    final customNotifier =
    ref.read(customWordsProvider.notifier);

    final theme = Theme.of(context);
    final pink = theme.colorScheme.primary;

    return Column(
      children: [

        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              TextField(
                controller: wordController,
                decoration: const InputDecoration(
                  labelText: 'Word (EN)',
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () async {
                    final en = wordController.text.trim();
                    if (en.isEmpty) return;

                    final pl =
                    await _translator.translateText(en);

                    await customNotifier.add(en, pl);
                    wordController.clear();
                  },
                  child: const Text('Add card'),
                ),
              ),
            ],
          ),
        ),


        Expanded(
          child: wordsAsync.when(
            loading: () =>
            const Center(child: CircularProgressIndicator()),
            error: (e, _) =>
                Center(child: Text('Error: $e')),
            data: (words) {
              final allWords = [
                ...words,
                ...customWords.map(
                      (e) => Word(
                    id: e.id,
                    en: e.en,
                    pl: e.pl,
                        isLearned: false,
                  ),
                ),
              ];

              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: allWords.length,
                itemBuilder: (context, index) {
                  final word = allWords[index];
                  final isLearned =
                  learned.contains(word.id);

                  return Container(
                    margin:
                    const EdgeInsets.only(bottom: 20),
                    padding: const EdgeInsets.symmetric(
                      vertical: 24,
                      horizontal: 16,
                    ),
                    decoration: BoxDecoration(
                      borderRadius:
                      BorderRadius.circular(24),
                      border: Border.all(
                        color: isLearned
                            ? Colors.green
                            : pink,
                        width: 3,
                      ),
                      color:
                      theme.colorScheme.surface,
                    ),
                    child: Column(
                      children: [
                        Text(
                          word.en,
                          textAlign: TextAlign.center,
                          style: theme
                              .textTheme.headlineMedium
                              ?.copyWith(
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          word.pl,
                          textAlign: TextAlign.center,
                          style: theme
                              .textTheme.titleLarge,
                        ),
                        const SizedBox(height: 24),
                        ElevatedButton(
                          style:
                          ElevatedButton.styleFrom(
                            backgroundColor:
                            pink,
                            foregroundColor:
                            Colors.white,
                            shape:
                            RoundedRectangleBorder(
                              borderRadius:
                              BorderRadius.circular(
                                  16),
                            ),
                          ),
                          onPressed: () {
                            learnedNotifier
                                .toggle(word.id);
                          },
                          child: Text(
                            isLearned
                                ? 'Oznacz jako nie wyuczone'
                                : 'Oznacz jako wyuczone',
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
