import 'dart:math';
import 'package:imposter_who/data/repositories/word_repository.dart';
import 'package:imposter_who/shared/models/game_phase.dart';
import 'package:imposter_who/shared/models/game_settings.dart';
import 'package:imposter_who/shared/models/game_state.dart';
import 'package:imposter_who/shared/models/player.dart';
import 'package:imposter_who/shared/models/player_role.dart';

class GameService {
  final WordRepository _wordRepository = WordRepository();
  final Random _random = Random();
  final double _trollModeAllLiarsChance = 0.25;

  Future<GameState> startGame(GameSettings settings) async {
    final wordEntry = await _wordRepository.getRandomWord(
      settings.selectedCategories,
    );

    final players = List<Player>.from(settings.players);
    final liarIds = <String>[];

    final availableIndices = List.generate(players.length, (i) => i);
    availableIndices.shuffle();

    final allLiars =
        settings.trollModeEnabled &&
        _random.nextDouble() < _trollModeAllLiarsChance;

    if (allLiars) {
      for (int i = 0; i < players.length; i++) {
        players[i] = players[i].copyWith(role: PlayerRole.liar);
        liarIds.add(players[i].id);
      }
    } else {
      for (
        int i = 0;
        i < settings.liarCount && i < availableIndices.length;
        i++
      ) {
        final liarIndex = availableIndices[i];
        players[liarIndex] = players[liarIndex].copyWith(role: PlayerRole.liar);
        liarIds.add(players[liarIndex].id);
      }
    }

    for (int i = 0; i < players.length; i++) {
      if (!liarIds.contains(players[i].id)) {
        players[i] = players[i].copyWith(role: PlayerRole.regular);
      }
    }

    final discussionStarterIndex = _random.nextInt(players.length);

    return GameState(
      players: players,
      secretWord: wordEntry?.word ?? '',
      liarHint: wordEntry?.hint,
      liarIds: liarIds,
      currentPlayerIndex: 0,
      phase: GamePhase.playerTurn,
      discussionStarterIndex: discussionStarterIndex,
      liarHintEnabled: settings.liarHintEnabled,
      timeLimitEnabled: settings.timeLimitEnabled,
      timeLimit: settings.timeLimit,
      originalSettings: settings,
    );
  }

  GameState nextPlayer(GameState currentState) {
    final nextIndex = currentState.currentPlayerIndex + 1;

    if (nextIndex >= currentState.players.length) {
      return currentState.copyWith(
        phase: GamePhase.discussion,
        discussionStartTime: DateTime.now(),
      );
    }

    return currentState.copyWith(currentPlayerIndex: nextIndex);
  }

  GameState startDiscussion(GameState currentState) {
    return currentState.copyWith(
      phase: GamePhase.discussion,
      discussionStartTime: DateTime.now(),
    );
  }

  GameState reveal(GameState currentState) {
    return currentState.copyWith(phase: GamePhase.reveal);
  }

  Future<GameState> reloadWordForLocale(
    GameState currentState,
    String locale,
  ) async {
    final effectiveLocale = locale == 'tr' ? 'tr' : 'en';
    final categories = await _wordRepository.getCategories(effectiveLocale);

    final selectedCategories = currentState.originalSettings.selectedCategories
        .map(
          (cat) => categories.firstWhere(
            (c) => c.id == cat.id,
            orElse: () => categories.first,
          ),
        )
        .toList();

    final wordEntry = await _wordRepository.getRandomWord(selectedCategories);

    return currentState.copyWith(
      secretWord: wordEntry?.word ?? currentState.secretWord,
      liarHint: wordEntry?.hint ?? currentState.liarHint,
    );
  }

  String getRandomConversationStarter(String locale) {
    final starters = locale == 'tr' ? _turkishStarters : _englishStarters;
    return starters[_random.nextInt(starters.length)];
  }

  static const List<String> _englishStarters = [
    "What do you think about this word?",
    "How would you describe this?",
    "What comes to mind when you hear this?",
    "Can anyone relate to this?",
    "Who do you think knows this?",
    "Let's discuss what we saw.",
    "What's your first impression?",
    "Does anyone seem suspicious?",
  ];

  static const List<String> _turkishStarters = [
    "Bu kelime hakkında ne düşünüyorsunuz?",
    "Bunu nasıl tanımlarsınız?",
    "Bunu duyduğunuzda aklınıza ne geliyor?",
    "Buna kimse katılabilir mi?",
    "Bunu kimin bildiğini düşünüyorsunuz?",
    "Gördüklerimizi tartışalım.",
    "İlk izleniminiz nedir?",
    "Kimse şüpheli görünüyor mu?",
  ];
}
