import 'package:imposter_who/shared/models/word_entry.dart';

class Category {
  final String id;
  final String nameKey;
  final String emoji;
  final bool isPremium;
  final List<WordEntry> words;

  Category({
    required this.id,
    required this.nameKey,
    required this.emoji,
    required this.isPremium,
    required this.words,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Category && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}
