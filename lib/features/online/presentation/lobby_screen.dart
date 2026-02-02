import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:imposter_who/core/theme/app_colors.dart';
import 'package:imposter_who/core/theme/app_text_styles.dart';
import 'package:imposter_who/l10n/app_localizations.dart';
import 'package:imposter_who/shared/models/online_room.dart';
import 'package:imposter_who/shared/providers/online_providers.dart';

class LobbyScreen extends ConsumerStatefulWidget {
  const LobbyScreen({super.key});

  @override
  ConsumerState<LobbyScreen> createState() => _LobbyScreenState();
}

class _LobbyScreenState extends ConsumerState<LobbyScreen> {
  bool _isStarting = false;
  bool _hasReceivedData = false;

  @override
  void initState() {
    super.initState();
  }

  Future<void> _leaveRoom() async {
    final roomCode = ref.read(currentRoomCodeProvider);
    if (roomCode == null) return;

    final deviceId = await ref.read(deviceIdProvider.future);
    final roomService = ref.read(roomServiceProvider);

    await roomService.leaveRoom(roomCode: roomCode, playerId: deviceId);
    ref.read(currentRoomCodeProvider.notifier).state = null;

    if (mounted) {
      context.go('/online');
    }
  }

  Future<void> _startGame() async {
    final roomCode = ref.read(currentRoomCodeProvider);
    if (roomCode == null) return;

    setState(() => _isStarting = true);

    try {
      final roomService = ref.read(roomServiceProvider);
      await roomService.startGame(roomCode);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to start game: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isStarting = false);
      }
    }
  }

  void _copyRoomCode(String code) {
    Clipboard.setData(ClipboardData(text: code));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          AppLocalizations.of(context)?.codeCopied ?? 'Room code copied!',
        ),
        backgroundColor: AppColors.primary,
        duration: const Duration(seconds: 2),
      ),
    );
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
                  onPressed: () => context.go('/online'),
                  child: Text(l10n?.back ?? 'Back'),
                ),
              ],
            ),
          ),
          data: (room) {
            if (room == null) {
              if (!_hasReceivedData) {
                return const Center(child: CircularProgressIndicator());
              }
              WidgetsBinding.instance.addPostFrameCallback((_) {
                ref.read(currentRoomCodeProvider.notifier).state = null;
                context.go('/online');
              });
              return const SizedBox.shrink();
            }

            if (!_hasReceivedData) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (mounted) setState(() => _hasReceivedData = true);
              });
            }

            if (room.status == RoomStatus.playing) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                context.go('/online/game');
              });
              return const SizedBox.shrink();
            }

            return deviceIdAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => Center(child: Text('Error: $error')),
              data: (deviceId) =>
                  _buildLobbyContent(context, l10n, room, deviceId),
            );
          },
        ),
      ),
    );
  }

  Widget _buildLobbyContent(
    BuildContext context,
    AppLocalizations? l10n,
    OnlineRoom room,
    String deviceId,
  ) {
    final isHost = room.hostId == deviceId;

    return Stack(
      children: [
        SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildHeader(context, l10n),
              const SizedBox(height: 24),
              _buildRoomCodeCard(room.roomCode, l10n),
              const SizedBox(height: 16),
              _buildCategoryCard(room, l10n),
              const SizedBox(height: 16),
              _buildPlayersCard(room, deviceId, l10n),
              const SizedBox(height: 16),
              _buildLeaveButton(l10n),
            ],
          ),
        ),
        if (isHost)
          Positioned(
            left: 16,
            right: 16,
            bottom: 16,
            child: _buildStartButton(room, l10n),
          ),
      ],
    );
  }

  Widget _buildHeader(BuildContext context, AppLocalizations? l10n) {
    return Column(
      children: [
        Text(
          l10n?.appTitle ?? 'IMPOSTER',
          style: AppTextStyles.appTitle.copyWith(color: AppColors.textPrimary),
        ),
        Transform.translate(
          offset: const Offset(0, -8),
          child: Text(
            l10n?.appSubtitle ?? 'WHO?',
            style: AppTextStyles.appSubtitle.copyWith(
              color: AppColors.textPrimary,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRoomCodeCard(String roomCode, AppLocalizations? l10n) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.startButtonGreen,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Text(
            l10n?.roomCode ?? 'ROOM CODE',
            style: AppTextStyles.sectionTitle.copyWith(
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            roomCode,
            style: AppTextStyles.displayLarge.copyWith(
              color: AppColors.textPrimary,
              letterSpacing: 8,
            ),
          ),
          const SizedBox(height: 16),
          GestureDetector(
            onTap: () => _copyRoomCode(roomCode),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              decoration: BoxDecoration(
                color: AppColors.textPrimary,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.copy, color: AppColors.surface, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    l10n?.copyCode ?? 'COPY CODE',
                    style: AppTextStyles.labelLarge.copyWith(
                      color: AppColors.surface,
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

  Widget _buildCategoryCard(OnlineRoom room, AppLocalizations? l10n) {
    final category = room.category;
    if (category == null) return const SizedBox.shrink();

    final categoryName = l10n != null
        ? _getCategoryName(l10n, category.nameKey)
        : category.nameKey;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Row(
        children: [
          Text(category.emoji, style: const TextStyle(fontSize: 24)),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n?.category ?? 'CATEGORY',
                style: AppTextStyles.sectionTitle.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              Text(
                categoryName,
                style: AppTextStyles.titleMedium.copyWith(
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.chipBackground,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              '${room.liarCount} 🥷',
              style: AppTextStyles.labelMedium.copyWith(
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlayersCard(
    OnlineRoom room,
    String deviceId,
    AppLocalizations? l10n,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('👥', style: const TextStyle(fontSize: 20)),
              const SizedBox(width: 8),
              Text(
                '${l10n?.players ?? 'PLAYERS'} (${room.players.length})',
                style: AppTextStyles.sectionTitle.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...room.players.asMap().entries.map((entry) {
            final index = entry.key;
            final player = entry.value;
            final isCurrentUser = player.id == deviceId;
            final isPlayerHost = player.id == room.hostId;
            final color = AppColors
                .playerCardColors[index % AppColors.playerCardColors.length];

            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(12),
                  border: isCurrentUser
                      ? Border.all(color: AppColors.primary, width: 2)
                      : null,
                ),
                child: Row(
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          player.name.isNotEmpty
                              ? player.name[0].toUpperCase()
                              : '?',
                          style: AppTextStyles.titleMedium.copyWith(
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        player.name,
                        style: AppTextStyles.titleMedium.copyWith(
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                    if (isPlayerHost)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.premiumAccent,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          'HOST',
                          style: AppTextStyles.labelSmall.copyWith(
                            color: AppColors.surface,
                          ),
                        ),
                      ),
                    if (isCurrentUser && !isPlayerHost)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          l10n?.you ?? 'YOU',
                          style: AppTextStyles.labelSmall.copyWith(
                            color: AppColors.surface,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            );
          }),
          if (room.players.length < 3)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                l10n?.waitingForPlayers ?? 'Waiting for more players...',
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.textTertiary,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildLeaveButton(AppLocalizations? l10n) {
    return GestureDetector(
      onTap: _leaveRoom,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.exit_to_app, color: AppColors.deleteRed, size: 20),
            const SizedBox(width: 8),
            Text(
              l10n?.leaveRoom ?? 'LEAVE ROOM',
              style: AppTextStyles.labelLarge.copyWith(
                color: AppColors.deleteRed,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStartButton(OnlineRoom room, AppLocalizations? l10n) {
    final canStart = room.players.length >= 3;

    return GestureDetector(
      onTap: canStart && !_isStarting ? _startGame : null,
      child: Container(
        height: 64,
        decoration: BoxDecoration(
          color: canStart && !_isStarting
              ? AppColors.startButtonGreen
              : AppColors.startButtonGreen.withOpacity(0.5),
          borderRadius: BorderRadius.circular(32),
          boxShadow: canStart && !_isStarting
              ? [
                  BoxShadow(
                    color: AppColors.startButtonGreen.withOpacity(0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (_isStarting)
              SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.textPrimary,
                ),
              )
            else
              Icon(Icons.play_arrow, color: AppColors.textPrimary, size: 28),
            const SizedBox(width: 8),
            Text(
              _isStarting
                  ? (l10n?.starting ?? 'STARTING...')
                  : (l10n?.startGame ?? 'START GAME'),
              style: AppTextStyles.buttonLarge.copyWith(
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getCategoryName(AppLocalizations l10n, String nameKey) {
    switch (nameKey) {
      case 'dailyItems':
        return l10n.dailyItems;
      case 'famousPeople':
        return l10n.famousPeople;
      case 'foodAndDrinks':
        return l10n.foodAndDrinks;
      case 'animals':
        return l10n.animals;
      case 'brandsAndLogos':
        return l10n.brandsAndLogos;
      case 'colorsAndShapes':
        return l10n.colorsAndShapes;
      case 'countriesAndCities':
        return l10n.countriesAndCities;
      default:
        return nameKey;
    }
  }
}
