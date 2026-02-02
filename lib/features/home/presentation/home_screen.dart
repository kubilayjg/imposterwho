import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:imposter_who/core/theme/app_colors.dart';
import 'package:imposter_who/core/theme/app_text_styles.dart';
import 'package:imposter_who/l10n/app_localizations.dart';
import 'package:imposter_who/shared/models/game_mode.dart';
import 'package:imposter_who/shared/providers/game_providers.dart';
import 'package:imposter_who/shared/widgets/app_bottom_sheet.dart';
import 'package:imposter_who/shared/widgets/categories_bottom_sheet.dart';
import 'package:imposter_who/shared/widgets/free_gift_dialog.dart';
import 'package:imposter_who/shared/widgets/how_to_play_dialog.dart';
import 'package:imposter_who/shared/widgets/imposter_count_bottom_sheet.dart';
import 'package:imposter_who/shared/widgets/players_bottom_sheet.dart';
import 'package:imposter_who/shared/widgets/section_card.dart';
import 'package:imposter_who/shared/widgets/time_limit_bottom_sheet.dart';
import 'package:share_plus/share_plus.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final settings = ref.watch(gameSettingsProvider);
    final locale = Localizations.localeOf(context).languageCode;
    final categoriesAsync = ref.watch(categoriesProvider(locale));

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildHeader(context, l10n),
                  const SizedBox(height: 24),
                  _buildGameModeSection(context, ref, l10n, settings.mode),
                  const SizedBox(height: 16),
                  _buildPlayersSection(context, l10n, settings.players),
                  const SizedBox(height: 16),
                  _buildCategoriesSection(
                    context,
                    l10n,
                    categoriesAsync,
                    settings.selectedCategories,
                  ),
                  const SizedBox(height: 16),
                  _buildImposterCountSection(context, l10n, settings),
                  const SizedBox(height: 16),
                  _buildTimeLimitSection(context, ref, l10n, settings),
                  const SizedBox(height: 16),
                  SectionToggleCard(
                    emoji: '💡',
                    title: l10n?.imposterHint ?? 'IMPOSTER HINT',
                    subtitle: l10n?.imposterHintDesc,
                    value: settings.liarHintEnabled,
                    onChanged: (value) {
                      ref
                          .read(gameSettingsProvider.notifier)
                          .setLiarHintEnabled(value);
                    },
                  ),
                  const SizedBox(height: 16),
                  _buildSupportSection(context, l10n, ref, settings),
                ],
              ),
            ),
            Positioned(
              left: 16,
              right: 16,
              bottom: 16,
              child: _buildStartGameButton(context, ref, l10n, settings),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, AppLocalizations? l10n) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              onPressed: () => HowToPlayDialog.show(context),
              icon: Icon(Icons.help_outline, color: AppColors.textSecondary),
            ),
            Expanded(
              child: Column(
                children: [
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      l10n?.appTitle ?? 'IMPOSTER',
                      style: AppTextStyles.appTitle.copyWith(
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                  Transform.translate(
                    offset: const Offset(0, -8),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        l10n?.appSubtitle ?? 'WHO?',
                        style: AppTextStyles.appSubtitle.copyWith(
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: () => context.go('/settings'),
              icon: Icon(
                Icons.settings_outlined,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildGameModeSection(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations? l10n,
    GameMode mode,
  ) {
    return SectionCard(
      emoji: '🎮',
      title: l10n?.gameMode ?? 'GAME MODE',
      showArrow: false,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: _GameModeButton(
                  icon: Icons.people,
                  label: l10n?.classic ?? 'Classic',
                  isSelected: mode == GameMode.classic,
                  onTap: () {
                    ref
                        .read(gameSettingsProvider.notifier)
                        .setMode(GameMode.classic);
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _GameModeButton(
                  icon: Icons.public,
                  label: l10n?.online ?? 'Online',
                  isSelected: mode == GameMode.online,
                  isDisabled: false,
                  onTap: () => context.go('/online'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            mode == GameMode.classic
                ? (l10n?.classicDesc ??
                      'Gather in the same room and pass the device between players.')
                : (l10n?.onlineDesc ??
                      'Play in your group chat (WhatsApp, iMessage, etc.)'),
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlayersSection(
    BuildContext context,
    AppLocalizations? l10n,
    List players,
  ) {
    return SectionCard(
      emoji: '✋',
      title: l10n?.players ?? 'PLAYERS',
      onTap: () => PlayersBottomSheet.show(context),
      content: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: players.map((player) {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.chipBackground,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.chipBorder),
            ),
            child: Text(
              player.name,
              style: AppTextStyles.labelMedium.copyWith(
                color: AppColors.textPrimary,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildCategoriesSection(
    BuildContext context,
    AppLocalizations? l10n,
    AsyncValue categoriesAsync,
    List selectedCategories,
  ) {
    return SectionCard(
      emoji: '🐔',
      title: l10n?.categories ?? 'CATEGORIES',
      onTap: () => CategoriesBottomSheet.show(context),
      content: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: selectedCategories.isEmpty
            ? [
                Text(
                  l10n?.selectAtLeastOneCategory ??
                      'Select at least one category',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textTertiary,
                  ),
                ),
              ]
            : selectedCategories.map((category) {
                final categoryName = l10n != null
                    ? _getCategoryName(l10n, category.nameKey)
                    : category.nameKey;
                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.chipBackground,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.chipBorder),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        category.emoji,
                        style: const TextStyle(fontSize: 14),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        categoryName,
                        style: AppTextStyles.labelMedium.copyWith(
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
      ),
    );
  }

  Widget _buildImposterCountSection(
    BuildContext context,
    AppLocalizations? l10n,
    settings,
  ) {
    return SectionCard(
      emoji: '🥷',
      title: l10n?.imposterCount ?? 'IMPOSTERS',
      onTap: () => ImposterCountBottomSheet.show(context),
      content: Text(
        '${settings.liarCount} Liar',
        style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textPrimary),
      ),
    );
  }

  Widget _buildSupportSection(
    BuildContext context,
    AppLocalizations? l10n,
    WidgetRef ref,
    settings,
  ) {
    return Column(
      children: [
        if (settings.trollModeUnlocked)
          SectionToggleCard(
            emoji: '😈',
            title: l10n?.trollMode ?? 'TROLL MODE',
            subtitle:
                l10n?.trollModeDesc ??
                'Sometimes everyone becomes the liar - chaos, confusion, and fun!',
            value: settings.trollModeEnabled,
            onChanged: (value) {
              ref
                  .read(gameSettingsProvider.notifier)
                  .setTrollModeEnabled(value);
            },
          )
        else
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF8E1),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.premiumAccent),
            ),
            child: GestureDetector(
              onTap: () => FreeGiftDialog.show(
                context,
                onAccept: () =>
                    ref.read(gameSettingsProvider.notifier).unlockTrollMode(),
              ),
              child: Row(
                children: [
                  Text('🎁', style: const TextStyle(fontSize: 20)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n?.freeGift ?? 'GET YOUR FREE GIFT',
                          style: AppTextStyles.titleSmall.copyWith(
                            color: AppColors.premiumAccent,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          l10n?.freeGiftDesc ?? 'We have a free gift for you!',
                          style: AppTextStyles.bodySmall.copyWith(
                            color: AppColors.premiumAccent.withOpacity(0.8),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.chevron_right, color: AppColors.premiumAccent),
                ],
              ),
            ),
          ),
        const SizedBox(height: 16),
        Text(
          l10n?.supportUs ?? 'WANT TO SUPPORT US?',
          style: AppTextStyles.sectionTitle.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 12),
        Column(
          children: [
            SizedBox(
              width: double.infinity,
              child: _SupportButton(
                icon: Icons.share,
                label: l10n?.shareWithFriends ?? 'SHARE',
                onTap: () => _shareWithFriends(context, l10n),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: _SupportButton(
                icon: Icons.star,
                label: l10n?.writeReview ?? 'REVIEW',
                onTap: () => _showWriteReviewStub(context, l10n),
              ),
            ),
          ],
        ),
      ],
    );
  }

  void _startGame(BuildContext context, WidgetRef ref, settings) async {
    final gameStateNotifier = ref.read(gameStateProvider.notifier);
    await gameStateNotifier.startGame(settings);
    if (context.mounted) {
      context.go('/player-card');
    }
  }

  void _showValidationErrors(
    BuildContext context,
    AppLocalizations? l10n,
    settings,
  ) {
    final errors = settings.getValidationErrors();
    if (errors.isEmpty) return;

    final errorMessages = errors.map((errorKey) {
      switch (errorKey) {
        case 'minPlayers':
          return l10n?.minPlayers ?? 'Minimum 3 players required';
        case 'maxPlayers':
          return l10n?.maxPlayers ?? 'Maximum 20 players allowed';
        case 'selectAtLeastOneCategory':
          return l10n?.selectAtLeastOneCategory ??
              'Please select at least one category';
        case 'invalidImposterCount':
          return l10n?.invalidImposterCount ??
              'Liar count must be at least 1 and less than the number of players';
        default:
          return l10n?.invalidSettings ?? 'Please check your game settings';
      }
    }).toList();

    final message = errorMessages.length == 1
        ? errorMessages.first
        : errorMessages.map((msg) => '• $msg').join('\n');

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: AppTextStyles.bodyMedium.copyWith(color: AppColors.onError),
        ),
        backgroundColor: AppColors.error,
        duration: const Duration(seconds: 4),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Widget _buildStartGameButton(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations? l10n,
    settings,
  ) {
    return Row(
      children: [
        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            color: AppColors.premiumAccent,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppColors.premiumAccent.withOpacity(0.3),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: IconButton(
            onPressed: () => FreeGiftDialog.show(
              context,
              onAccept: () =>
                  ref.read(gameSettingsProvider.notifier).unlockTrollMode(),
            ),
            icon: Icon(Icons.workspace_premium, color: Colors.white, size: 32),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: GestureDetector(
            onTap: () {
              if (settings.isValid) {
                _startGame(context, ref, settings);
              } else {
                _showValidationErrors(context, l10n, settings);
              }
            },
            child: Container(
              height: 64,
              decoration: BoxDecoration(
                color: settings.isValid
                    ? AppColors.startButtonGreen
                    : AppColors.startButtonGreen.withOpacity(0.5),
                borderRadius: BorderRadius.circular(32),
                boxShadow: settings.isValid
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
                  Icon(
                    Icons.play_arrow,
                    color: AppColors.textPrimary,
                    size: 28,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    l10n?.startGame ?? 'START GAME',
                    style: AppTextStyles.buttonLarge.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTimeLimitSection(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations? l10n,
    settings,
  ) {
    final selectedMinutes = settings.timeLimit?.inMinutes ?? 3;
    final minuteLabel = selectedMinutes == 1
        ? (l10n?.minuteSingular ?? 'Minute')
        : (l10n?.minutePlural ?? 'Minutes');
    final timeLimitText = settings.timeLimitEnabled
        ? '$selectedMinutes $minuteLabel'
        : (l10n?.timeLimitOff ?? 'Off');

    return GestureDetector(
      onTap: settings.timeLimitEnabled
          ? () => TimeLimitBottomSheet.show(context)
          : null,
      child: Container(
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
                Text('⏰', style: const TextStyle(fontSize: 20)),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n?.timeLimit ?? 'TIME LIMIT',
                    style: AppTextStyles.sectionTitle.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
                Switch(
                  value: settings.timeLimitEnabled,
                  onChanged: (value) {
                    ref
                        .read(gameSettingsProvider.notifier)
                        .setTimeLimitEnabled(value);
                    if (value && settings.timeLimit == null) {
                      ref
                          .read(gameSettingsProvider.notifier)
                          .setTimeLimit(const Duration(minutes: 3));
                    }
                  },
                ),
                if (settings.timeLimitEnabled)
                  Icon(Icons.chevron_right, color: AppColors.textTertiary),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              timeLimitText,
              style: AppTextStyles.bodyMedium.copyWith(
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

  void _shareWithFriends(BuildContext context, AppLocalizations? l10n) {
    const shareText = 'Check out this awesome party game!';
    const shareLink = 'https://example.com/imposter-who';
    Share.share('$shareText $shareLink');
  }

  void _showWriteReviewStub(BuildContext context, AppLocalizations? l10n) {
    AppBottomSheet.show(
      context: context,
      title: l10n?.writeReview ?? 'WRITE A REVIEW',
      subtitle: 'Coming soon!',
      child: Column(
        children: [
          Icon(Icons.star_outline, size: 64, color: AppColors.textSecondary),
          const SizedBox(height: 16),
          Text(
            'Review functionality will be available soon.',
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _GameModeButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final bool isDisabled;
  final VoidCallback? onTap;

  const _GameModeButton({
    required this.icon,
    required this.label,
    required this.isSelected,
    this.isDisabled = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isDisabled ? null : onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.cardBorder,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 20,
              color: isDisabled
                  ? AppColors.textTertiary
                  : isSelected
                  ? AppColors.onPrimary
                  : AppColors.textPrimary,
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: AppTextStyles.labelLarge.copyWith(
                color: isDisabled
                    ? AppColors.textTertiary
                    : isSelected
                    ? AppColors.onPrimary
                    : AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SupportButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _SupportButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.confirmYellow,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 20, color: AppColors.textPrimary),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                label,
                style: AppTextStyles.labelLarge.copyWith(
                  color: AppColors.textPrimary,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
