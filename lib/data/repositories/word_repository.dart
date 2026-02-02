import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:imposter_who/shared/models/category.dart';
import 'package:imposter_who/shared/models/word_entry.dart';

class WordRepository {
  static final Map<String, List<WordEntry>> _cache = {};

  Future<List<Category>> getCategories(String locale) async {
    final categories = <Category>[];
    final effectiveLocale = locale == 'tr' ? 'tr' : 'en';

    final categoryConfigs = [
      {
        'id': 'daily_items',
        'nameKey': 'dailyItems',
        'emoji': '📦',
        'isPremium': false,
        'file': effectiveLocale == 'tr'
            ? 'gunluk_esyalar.json'
            : 'daily_items.json',
      },
      {
        'id': 'famous_people',
        'nameKey': 'famousPeople',
        'emoji': '👤',
        'isPremium': false,
        'file': effectiveLocale == 'tr'
            ? 'unlu_insanlar.json'
            : 'famous_people.json',
      },
      {
        'id': 'food_and_drinks',
        'nameKey': 'foodAndDrinks',
        'emoji': '🍔',
        'isPremium': false,
        'file': effectiveLocale == 'tr'
            ? 'yiyecek_ve_icecekler.json'
            : 'food_and_drinks.json',
      },
      {
        'id': 'animals',
        'nameKey': 'animals',
        'emoji': '🐾',
        'isPremium': true,
        'file': effectiveLocale == 'tr' ? 'hayvanlar.json' : 'animals.json',
      },
      {
        'id': 'brands_and_logos',
        'nameKey': 'brandsAndLogos',
        'emoji': '🏷️',
        'isPremium': true,
        'file': effectiveLocale == 'tr'
            ? 'markalar_ve_logolar.json'
            : 'brands_and_logos.json',
      },
      {
        'id': 'colors_and_shapes',
        'nameKey': 'colorsAndShapes',
        'emoji': '🎨',
        'isPremium': true,
        'file': effectiveLocale == 'tr'
            ? 'renkler_ve_sekiller.json'
            : 'colors_and_shapes.json',
      },
      {
        'id': 'countries_and_cities',
        'nameKey': 'countriesAndCities',
        'emoji': '🌍',
        'isPremium': true,
        'file': effectiveLocale == 'tr'
            ? 'ulkeler_ve_sehirler.json'
            : 'countries_and_cities.json',
      },
    ];

    for (final config in categoryConfigs) {
      final words = await _loadWords(effectiveLocale, config['file'] as String);
      categories.add(
        Category(
          id: config['id'] as String,
          nameKey: config['nameKey'] as String,
          emoji: config['emoji'] as String,
          isPremium: config['isPremium'] as bool,
          words: words,
        ),
      );
    }

    return categories;
  }

  Future<List<WordEntry>> _loadWords(String locale, String filename) async {
    final cacheKey = '$locale/$filename';

    if (_cache.containsKey(cacheKey)) {
      return _cache[cacheKey]!;
    }

    try {
      final String jsonString = await rootBundle.loadString(
        'assets/words/$locale/$filename',
      );
      final List<dynamic> jsonList = json.decode(jsonString);
      final words = jsonList
          .map((e) => WordEntry.fromJson(e as Map<String, dynamic>))
          .toList();
      _cache[cacheKey] = words;
      return words;
    } catch (e) {
      return [];
    }
  }

  Future<WordEntry?> getRandomWord(List<Category> categories) async {
    final allWords = <WordEntry>[];
    for (final category in categories) {
      allWords.addAll(category.words);
    }

    if (allWords.isEmpty) {
      return null;
    }

    allWords.shuffle();
    return allWords.first;
  }
}
