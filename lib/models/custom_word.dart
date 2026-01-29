class CustomWord {
  final String id;
  final String en;
  final String pl;

  CustomWord({
    required this.id,
    required this.en,
    required this.pl,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'en': en,
    'pl': pl,
  };

  factory CustomWord.fromJson(Map<String, dynamic> json) {
    return CustomWord(
      id: json['id'],
      en: json['en'],
      pl: json['pl'],
    );
  }
}
