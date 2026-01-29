class DictionaryApi {
  Future<List<Map<String, dynamic>>> fetchWords() async {
    await Future.delayed(const Duration(seconds: 1));

    return [
      {'word': 'kot', 'translation': 'cat'},
      {'word': 'dom', 'translation': 'house'},
      {'word': 'karta', 'translation': 'card'},
    ];
  }
}
