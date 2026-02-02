import 'package:imposter_who/shared/models/game_phase.dart';
import 'package:imposter_who/shared/models/game_settings.dart';
import 'package:imposter_who/shared/models/player.dart';

class GameState {
  final List<Player> players;
  final String secretWord;
  final String? liarHint;
  final List<String> liarIds;
  final int currentPlayerIndex;
  final GamePhase phase;
  final int discussionStarterIndex;
  final bool liarHintEnabled;
  final bool timeLimitEnabled;
  final Duration? timeLimit;
  final DateTime? discussionStartTime;
  final GameSettings originalSettings;

  GameState({
    required this.players,
    required this.secretWord,
    this.liarHint,
    required this.liarIds,
    this.currentPlayerIndex = 0,
    this.phase = GamePhase.setup,
    this.discussionStarterIndex = 0,
    this.liarHintEnabled = false,
    this.timeLimitEnabled = false,
    this.timeLimit,
    this.discussionStartTime,
    required this.originalSettings,
  });

  GameState copyWith({
    List<Player>? players,
    String? secretWord,
    String? liarHint,
    List<String>? liarIds,
    int? currentPlayerIndex,
    GamePhase? phase,
    int? discussionStarterIndex,
    bool? liarHintEnabled,
    bool? timeLimitEnabled,
    Duration? timeLimit,
    DateTime? discussionStartTime,
    GameSettings? originalSettings,
  }) {
    return GameState(
      players: players ?? this.players,
      secretWord: secretWord ?? this.secretWord,
      liarHint: liarHint ?? this.liarHint,
      liarIds: liarIds ?? this.liarIds,
      currentPlayerIndex: currentPlayerIndex ?? this.currentPlayerIndex,
      phase: phase ?? this.phase,
      discussionStarterIndex:
          discussionStarterIndex ?? this.discussionStarterIndex,
      liarHintEnabled: liarHintEnabled ?? this.liarHintEnabled,
      timeLimitEnabled: timeLimitEnabled ?? this.timeLimitEnabled,
      timeLimit: timeLimit ?? this.timeLimit,
      discussionStartTime: discussionStartTime ?? this.discussionStartTime,
      originalSettings: originalSettings ?? this.originalSettings,
    );
  }

  bool get allPlayersViewed => currentPlayerIndex >= players.length;

  Player? get currentPlayer {
    if (currentPlayerIndex >= 0 && currentPlayerIndex < players.length) {
      return players[currentPlayerIndex];
    }
    return null;
  }

  Player get discussionStarter => players[discussionStarterIndex];
}
