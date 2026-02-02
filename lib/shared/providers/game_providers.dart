import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:imposter_who/data/repositories/word_repository.dart';
import 'package:imposter_who/shared/models/category.dart';
import 'package:imposter_who/shared/models/game_mode.dart';
import 'package:imposter_who/shared/models/game_settings.dart';
import 'package:imposter_who/shared/models/game_state.dart';
import 'package:imposter_who/shared/models/player.dart';
import 'package:imposter_who/shared/services/game_service.dart';

final wordRepositoryProvider = Provider<WordRepository>((ref) {
  return WordRepository();
});

final categoriesProvider = FutureProvider.family<List<Category>, String>((
  ref,
  locale,
) async {
  final repository = ref.watch(wordRepositoryProvider);
  return await repository.getCategories(locale);
});

final gameServiceProvider = Provider<GameService>((ref) {
  return GameService();
});

final gameSettingsProvider =
    StateNotifierProvider<GameSettingsNotifier, GameSettings>((ref) {
      return GameSettingsNotifier();
    });

class GameSettingsNotifier extends StateNotifier<GameSettings> {
  GameSettingsNotifier()
    : super(
        GameSettings(
          mode: GameMode.classic,
          players: [
            Player(id: '1', name: 'Player 1'),
            Player(id: '2', name: 'Player 2'),
            Player(id: '3', name: 'Player 3'),
          ],
          selectedCategories: [],
          liarCount: 1,
          timeLimit: const Duration(minutes: 3),
        ),
      );

  void setMode(GameMode mode) {
    state = state.copyWith(mode: mode);
  }

  void addPlayer(String name) {
    if (state.players.length >= 20) return;
    final newPlayer = Player(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
    );
    state = state.copyWith(players: [...state.players, newPlayer]);
  }

  void updatePlayer(String id, String name) {
    state = state.copyWith(
      players: state.players.map((p) {
        if (p.id == id) {
          return p.copyWith(name: name);
        }
        return p;
      }).toList(),
    );
  }

  void removePlayer(String id) {
    if (state.players.length <= 3) return;
    state = state.copyWith(
      players: state.players.where((p) => p.id != id).toList(),
    );
  }

  void setSelectedCategories(List<Category> categories) {
    state = state.copyWith(selectedCategories: categories);
  }

  void setLiarCount(int count) {
    state = state.copyWith(liarCount: count);
  }

  void setTimeLimitEnabled(bool enabled) {
    state = state.copyWith(timeLimitEnabled: enabled);
  }

  void setTimeLimit(Duration duration) {
    state = state.copyWith(timeLimit: duration);
  }

  void setLiarHintEnabled(bool enabled) {
    state = state.copyWith(liarHintEnabled: enabled);
  }

  void unlockTrollMode() {
    state = state.copyWith(trollModeUnlocked: true);
  }

  void setTrollModeEnabled(bool enabled) {
    state = state.copyWith(
      trollModeEnabled: enabled,
      trollModeUnlocked: enabled ? true : state.trollModeUnlocked,
    );
  }

  void reset() {
    state = GameSettings(
      mode: GameMode.classic,
      players: [
        Player(id: '1', name: 'Player 1'),
        Player(id: '2', name: 'Player 2'),
        Player(id: '3', name: 'Player 3'),
      ],
      selectedCategories: [],
      liarCount: 1,
      timeLimit: const Duration(minutes: 3),
    );
  }
}

final gameStateProvider = StateNotifierProvider<GameStateNotifier, GameState?>((
  ref,
) {
  return GameStateNotifier(ref);
});

class GameStateNotifier extends StateNotifier<GameState?> {
  final Ref _ref;

  GameStateNotifier(this._ref) : super(null);

  Future<void> startGame(GameSettings settings) async {
    final service = _ref.read(gameServiceProvider);
    final newState = await service.startGame(settings);
    state = newState;
  }

  void nextPlayer() {
    if (state == null) return;
    final service = _ref.read(gameServiceProvider);
    state = service.nextPlayer(state!);
  }

  void startDiscussion() {
    if (state == null) return;
    final service = _ref.read(gameServiceProvider);
    state = service.startDiscussion(state!);
  }

  void reveal() {
    if (state == null) return;
    final service = _ref.read(gameServiceProvider);
    state = service.reveal(state!);
  }

  Future<void> restartWithSameSettings() async {
    if (state == null) return;
    final settings = state!.originalSettings;
    await startGame(settings);
  }

  Future<void> reloadWordForLocale(String locale) async {
    if (state == null) return;
    final service = _ref.read(gameServiceProvider);
    state = await service.reloadWordForLocale(state!, locale);
  }

  void reset() {
    state = null;
  }
}
