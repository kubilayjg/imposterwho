import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:imposter_who/core/theme/app_colors.dart';
import 'package:imposter_who/core/theme/app_text_styles.dart';
import 'package:imposter_who/l10n/app_localizations.dart';
import 'package:imposter_who/shared/providers/game_providers.dart';

class ImposterCountBottomSheet extends ConsumerWidget {
  const ImposterCountBottomSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: true,
      enableDrag: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const ImposterCountBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final settings = ref.watch(gameSettingsProvider);
    final playerCount = settings.players.length;
    final maxLiars = _getMaxLiars(playerCount);
    final currentCount = settings.liarCount.clamp(1, maxLiars);

    final screenHeight = MediaQuery.of(context).size.height;

    return Container(
      constraints: BoxConstraints(maxHeight: screenHeight * 0.6),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 12),
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.divider,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            l10n?.selectImposterCount ?? 'SELECT IMPOSTER COUNT',
            style: AppTextStyles.headlineSmall.copyWith(
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _getDescription(l10n, playerCount, maxLiars),
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: List.generate(maxLiars, (index) {
                final count = index + 1;
                final isSelected = currentCount == count;

                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: GestureDetector(
                    onTap: () {
                      ref
                          .read(gameSettingsProvider.notifier)
                          .setLiarCount(count);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 16,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.confirmYellow
                            : AppColors.surface,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isSelected
                              ? AppColors.confirmYellow
                              : AppColors.cardBorder,
                          width: isSelected ? 2 : 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              '$count ${l10n != null ? l10n!.nImposters(count).replaceAll("$count ", "") : "Liar"}',
                              style: AppTextStyles.bodyLarge.copyWith(
                                fontWeight: isSelected
                                    ? FontWeight.w600
                                    : FontWeight.w400,
                              ),
                            ),
                          ),
                          if (isSelected)
                            Icon(
                              Icons.check,
                              size: 24,
                              color: AppColors.textPrimary,
                            ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.of(context).pop(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.onPrimary,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                ),
                child: Text(l10n?.confirm ?? 'CONFIRM'),
              ),
            ),
          ),
        ],
      ),
    );
  }

  int _getMaxLiars(int playerCount) {
    if (playerCount <= 5) return 1;
    if (playerCount <= 8) return 2;
    if (playerCount <= 12) return 3;
    if (playerCount <= 16) return 4;
    return 5;
  }

  String _getDescription(
    AppLocalizations? l10n,
    int playerCount,
    int maxLiars,
  ) {
    if (l10n != null) {
      return l10n!.imposterCountDesc(
        playerCount <= 5
            ? 3
            : playerCount <= 8
            ? 6
            : playerCount <= 12
            ? 9
            : playerCount <= 16
            ? 13
            : 17,
        playerCount <= 5
            ? 5
            : playerCount <= 8
            ? 8
            : playerCount <= 12
            ? 12
            : playerCount <= 16
            ? 16
            : 20,
        maxLiars,
      );
    }
    if (playerCount <= 5) {
      return '3-5 players can have 1 liar.';
    } else if (playerCount <= 8) {
      return '6-8 players can have 1-2 liars.';
    } else if (playerCount <= 12) {
      return '9-12 players can have 1-3 liars.';
    } else if (playerCount <= 16) {
      return '13-16 players can have 1-4 liars.';
    }
    return '17-20 players can have 1-5 liars.';
  }
}
