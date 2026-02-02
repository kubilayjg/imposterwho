class WordEntry {
  final String word;
  final String hint;

  WordEntry({required this.word, required this.hint});

  factory WordEntry.fromJson(Map<String, dynamic> json) {
    return WordEntry(
      word: json['word'] as String,
      hint: json['hint'] as String,
    );
  }
}
