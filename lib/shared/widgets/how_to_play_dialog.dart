import 'package:flutter/material.dart';
import 'package:imposter_who/core/theme/app_colors.dart';
import 'package:imposter_who/core/theme/app_text_styles.dart';
import 'package:imposter_who/l10n/app_localizations.dart';

class HowToPlayDialog extends StatelessWidget {
  const HowToPlayDialog({super.key});

  static Future<void> show(BuildContext context) {
    return showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.6),
      builder: (context) => const HowToPlayDialog(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final steps = [
      l10n?.howToPlayStep1 ??
          'Gather 3-5 friends and pass the phone around.',
      l10n?.howToPlayStep2 ??
          'Each player swipes to see the secret word - except one person, who will see "imposter".',
      l10n?.howToPlayStep3 ??
          'In turn, players say a word related to the secret word.',
      l10n?.howToPlayStep4 ??
          'The imposter should imitate without knowing the word and try not to reveal themselves.',
      l10n?.howToPlayStep5 ??
          'Keep giving clues and talking until someone thinks they found it.',
      l10n?.howToPlayStep6 ??
          'When you\'re ready, vote for who you think the imposter is - then tap to see the truth!',
    ];

    return Dialog(
      insetPadding: const EdgeInsets.all(16),
      backgroundColor: AppColors.primary,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n?.howToPlayTitle ?? 'How to Play',
                      style: AppTextStyles.headlineMedium.copyWith(
                        color: AppColors.onPrimary,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: Icon(
                      Icons.close,
                      color: AppColors.onPrimary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Flexible(
                child: SingleChildScrollView(
                  child: Column(
                    children: steps.asMap().entries.map((entry) {
                      final index = entry.key + 1;
                      final text = entry.value;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              index.toString(),
                              style: AppTextStyles.headlineLarge.copyWith(
                                color: AppColors.error,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Text(
                                text,
                                style: AppTextStyles.bodyLarge.copyWith(
                                  color: AppColors.onPrimary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
