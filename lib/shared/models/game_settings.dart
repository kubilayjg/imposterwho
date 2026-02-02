import 'package:imposter_who/shared/models/category.dart';
import 'package:imposter_who/shared/models/game_mode.dart';
import 'package:imposter_who/shared/models/player.dart';

class GameSettings {
  final GameMode mode;
  final List<Player> players;
  final List<Category> selectedCategories;
  final int liarCount;
  final bool timeLimitEnabled;
  final Duration? timeLimit;
  final bool liarHintEnabled;
  final bool trollModeUnlocked;
  final bool trollModeEnabled;

  GameSettings({
    required this.mode,
    required this.players,
    required this.selectedCategories,
    required this.liarCount,
    this.timeLimitEnabled = false,
    this.timeLimit,
    this.liarHintEnabled = false,
    this.trollModeUnlocked = false,
    this.trollModeEnabled = false,
  });

  GameSettings copyWith({
    GameMode? mode,
    List<Player>? players,
    List<Category>? selectedCategories,
    int? liarCount,
    bool? timeLimitEnabled,
    Duration? timeLimit,
    bool? liarHintEnabled,
    bool? trollModeUnlocked,
    bool? trollModeEnabled,
  }) {
    return GameSettings(
      mode: mode ?? this.mode,
      players: players ?? this.players,
      selectedCategories: selectedCategories ?? this.selectedCategories,
      liarCount: liarCount ?? this.liarCount,
      timeLimitEnabled: timeLimitEnabled ?? this.timeLimitEnabled,
      timeLimit: timeLimit ?? this.timeLimit,
      liarHintEnabled: liarHintEnabled ?? this.liarHintEnabled,
      trollModeUnlocked: trollModeUnlocked ?? this.trollModeUnlocked,
      trollModeEnabled: trollModeEnabled ?? this.trollModeEnabled,
    );
  }

  bool get isValid {
    return players.length >= 3 &&
        players.length <= 20 &&
        selectedCategories.isNotEmpty &&
        liarCount > 0 &&
        liarCount < players.length;
  }

  List<String> getValidationErrors() {
    final errors = <String>[];
    if (players.length < 3) {
      errors.add('minPlayers');
    }
    if (players.length > 20) {
      errors.add('maxPlayers');
    }
    if (selectedCategories.isEmpty) {
      errors.add('selectAtLeastOneCategory');
    }
    if (liarCount <= 0 || liarCount >= players.length) {
      errors.add('invalidImposterCount');
    }
    return errors;
  }
}
