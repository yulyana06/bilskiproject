class Word {
  final String id;
  final String en;
  final String pl;
  final bool isLearned;

  const Word({
    required this.id,
    required this.en,
    required this.pl,
    required this.isLearned,
  });

  Word copyWith({
    bool? isLearned,
  }) {
    return Word(
      id: id,
      en: en,
      pl: pl,
      isLearned: isLearned ?? this.isLearned,
    );
  }
}
