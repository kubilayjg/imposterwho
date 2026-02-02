import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:imposter_who/core/theme/app_colors.dart';
import 'package:imposter_who/core/theme/app_text_styles.dart';
import 'package:imposter_who/l10n/app_localizations.dart';
import 'package:imposter_who/shared/models/online_room.dart';
import 'package:imposter_who/shared/providers/online_providers.dart';

class OnlineGameScreen extends ConsumerStatefulWidget {
  const OnlineGameScreen({super.key});

  @override
  ConsumerState<OnlineGameScreen> createState() => _OnlineGameScreenState();
}

class _OnlineGameScreenState extends ConsumerState<OnlineGameScreen> {
  bool _isRevealed = false;

  Future<void> _showResults() async {
    final roomCode = ref.read(currentRoomCodeProvider);
    if (roomCode == null) return;

    final roomService = ref.read(roomServiceProvider);
    await roomService.showResults(roomCode);
  }

  Future<void> _nextRound() async {
    final roomCode = ref.read(currentRoomCodeProvider);
    if (roomCode == null) return;

    final roomService = ref.read(roomServiceProvider);
    await roomService.nextRound(roomCode);

    setState(() {
      _isRevealed = false;
    });
  }

  Future<void> _leaveGame() async {
    final roomCode = ref.read(currentRoomCodeProvider);
    if (roomCode == null) return;

    final deviceId = await ref.read(deviceIdProvider.future);
    final roomService = ref.read(roomServiceProvider);

    await roomService.leaveRoom(roomCode: roomCode, playerId: deviceId);
    ref.read(currentRoomCodeProvider.notifier).state = null;

    if (mounted) {
      context.go('/');
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final roomAsync = ref.watch(currentRoomProvider);
    final deviceIdAsync = ref.watch(deviceIdProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: roomAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, _) => Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Error: $error'),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => context.go('/'),
                  child: Text(l10n?.back ?? 'Back'),
                ),
              ],
            ),
          ),
          data: (room) {
            if (room == null) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                ref.read(currentRoomCodeProvider.notifier).state = null;
                context.go('/online');
              });
              return const SizedBox.shrink();
            }

            return deviceIdAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => Center(child: Text('Error: $error')),
              data: (deviceId) => room.showingResults
                  ? _buildResultView(context, l10n, room, deviceId)
                  : _buildGameView(context, l10n, room, deviceId),
            );
          },
        ),
      ),
    );
  }

  Widget _buildGameView(
    BuildContext context,
    AppLocalizations? l10n,
    OnlineRoom room,
    String deviceId,
  ) {
    final isLiar = room.isLiar(deviceId);
    final player = room.getPlayer(deviceId);
    final isHost = room.hostId == deviceId;

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          const Spacer(),
          if (player != null) ...[
            Text(
              player.name,
              style: AppTextStyles.headlineMedium.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 24),
          ],
          GestureDetector(
            onLongPress: () {
              setState(() => _isRevealed = true);
            },
            onLongPressEnd: (_) {
              setState(() => _isRevealed = false);
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 24),
              decoration: BoxDecoration(
                color: _isRevealed
                    ? (isLiar
                          ? AppColors.imposterCardCyan
                          : AppColors.playerCardYellow)
                    : AppColors.primary,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color:
                        (_isRevealed
                                ? (isLiar
                                      ? AppColors.imposterCardCyan
                                      : AppColors.playerCardYellow)
                                : AppColors.primary)
                            .withOpacity(0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                children: [
                  if (!_isRevealed) ...[
                    Icon(Icons.touch_app, color: AppColors.surface, size: 48),
                    const SizedBox(height: 16),
                    Text(
                      l10n?.holdToReveal ?? 'HOLD TO REVEAL',
                      style: AppTextStyles.titleLarge.copyWith(
                        color: AppColors.surface,
                      ),
                    ),
                  ] else if (isLiar) ...[
                    Text('🥷', style: const TextStyle(fontSize: 64)),
                    const SizedBox(height: 16),
                    Text(
                      l10n?.youAreImposter ?? 'YOU ARE THE LIAR!',
                      style: AppTextStyles.headlineMedium.copyWith(
                        color: AppColors.textPrimary,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      l10n?.blendIn ?? 'Try to blend in!',
                      style: AppTextStyles.bodyLarge.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ] else ...[
                    Text('🔑', style: const TextStyle(fontSize: 64)),
                    const SizedBox(height: 16),
                    Text(
                      l10n?.secretWord ?? 'SECRET WORD',
                      style: AppTextStyles.sectionTitle.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      room.secretWord ?? '???',
                      style: AppTextStyles.displayMedium.copyWith(
                        color: AppColors.textPrimary,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 32),
          Text(
            l10n?.dontShowOthers ?? "Don't show this to others!",
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textTertiary,
              fontStyle: FontStyle.italic,
            ),
          ),
          const Spacer(),
          if (isHost) ...[
            GestureDetector(
              onTap: _showResults,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: AppColors.confirmYellow,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.visibility, color: AppColors.textPrimary),
                    const SizedBox(width: 8),
                    Text(
                      l10n?.showResults ?? 'SHOW RESULTS',
                      style: AppTextStyles.buttonLarge.copyWith(
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
          ],
          GestureDetector(
            onTap: _leaveGame,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.exit_to_app, color: AppColors.deleteRed, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    l10n?.leaveGame ?? 'LEAVE GAME',
                    style: AppTextStyles.labelLarge.copyWith(
                      color: AppColors.deleteRed,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResultView(
    BuildContext context,
    AppLocalizations? l10n,
    OnlineRoom room,
    String deviceId,
  ) {
    final isHost = room.hostId == deviceId;
    final liars = room.players
        .where((p) => room.liarIds.contains(p.id))
        .toList();

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          const Spacer(),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.imposterCardCyan,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              children: [
                Text(
                  l10n?.theImposters ?? 'THE IMPOSTERS',
                  style: AppTextStyles.sectionTitle.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 16),
                ...liars.map(
                  (liar) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('🥷', style: const TextStyle(fontSize: 24)),
                        const SizedBox(width: 8),
                        Text(
                          liar.name,
                          style: AppTextStyles.headlineMedium.copyWith(
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.playerCardYellow,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              children: [
                Text(
                  l10n?.theSecretWord ?? 'THE SECRET WORD',
                  style: AppTextStyles.sectionTitle.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  room.secretWord ?? '???',
                  style: AppTextStyles.displayMedium.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
          if (isHost) ...[
            GestureDetector(
              onTap: _nextRound,
              child: Container(
                width: double.infinity,
                height: 64,
                decoration: BoxDecoration(
                  color: AppColors.startButtonGreen,
                  borderRadius: BorderRadius.circular(32),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.startButtonGreen.withOpacity(0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.refresh, color: AppColors.textPrimary, size: 28),
                    const SizedBox(width: 8),
                    Text(
                      l10n?.nextRound ?? 'NEXT ROUND',
                      style: AppTextStyles.buttonLarge.copyWith(
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
          ],
          GestureDetector(
            onTap: _leaveGame,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.exit_to_app, color: AppColors.deleteRed, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    l10n?.leaveGame ?? 'LEAVE GAME',
                    style: AppTextStyles.labelLarge.copyWith(
                      color: AppColors.deleteRed,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
