class Flashcard {
  final String word;
  final String translation;
  final bool learned;

  Flashcard({
    required this.word,
    required this.translation,
    this.learned = false,
  });

  Flashcard copyWith({bool? learned}) {
    return Flashcard(
      word: word,
      translation: translation,
      learned: learned ?? this.learned,
    );
  }

  Map<String, dynamic> toJson() => {
    'word': word,
    'translation': translation,
    'learned': learned,
  };

  factory Flashcard.fromJson(Map<String, dynamic> json) {
    return Flashcard(
      word: json['word'],
      translation: json['translation'],
      learned: json['learned'] ?? false,
    );
  }
}
