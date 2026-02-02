import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:imposter_who/core/theme/app_colors.dart';
import 'package:imposter_who/core/theme/app_text_styles.dart';
import 'package:imposter_who/l10n/app_localizations.dart';
import 'package:imposter_who/shared/providers/game_providers.dart';
import 'package:imposter_who/shared/widgets/app_bottom_sheet.dart';

class TimeLimitBottomSheet extends ConsumerWidget {
  const TimeLimitBottomSheet({super.key});

  static Future<void> show(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AppBottomSheet.show(
      context: context,
      title: l10n?.timeLimitSelectTitle ?? 'SELECT TIME LIMIT',
      subtitle:
          l10n?.timeLimitSelectDesc ??
          'Choose a time limit between 1 and 10 minutes.',
      confirmText: l10n?.confirm ?? 'CONFIRM',
      onConfirm: () {},
      child: const TimeLimitBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final settings = ref.watch(gameSettingsProvider);
    final selectedMinutes = settings.timeLimit?.inMinutes ?? 3;
    final options = List.generate(10, (index) => index + 1);

    return Column(
      children: options.map((minutes) {
        final isSelected = selectedMinutes == minutes;
        final minuteLabel = minutes == 1
            ? (l10n?.minuteSingular ?? 'Minute')
            : (l10n?.minutePlural ?? 'Minutes');
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: GestureDetector(
            onTap: () {
              ref
                  .read(gameSettingsProvider.notifier)
                  .setTimeLimit(Duration(minutes: minutes));
              ref.read(gameSettingsProvider.notifier).setTimeLimitEnabled(true);
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.confirmYellow : AppColors.surface,
                borderRadius: BorderRadius.circular(16),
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
                      '$minutes $minuteLabel',
                      style: AppTextStyles.bodyLarge.copyWith(
                        fontWeight:
                            isSelected ? FontWeight.w600 : FontWeight.w400,
                      ),
                    ),
                  ),
                  if (isSelected)
                    Icon(Icons.check, size: 24, color: AppColors.textPrimary),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
