import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:imposter_who/core/theme/app_colors.dart';
import 'package:imposter_who/core/theme/app_text_styles.dart';
import 'package:imposter_who/l10n/app_localizations.dart';
import 'package:imposter_who/shared/providers/locale_provider.dart';
import 'package:imposter_who/shared/widgets/app_bottom_sheet.dart';

class LanguageBottomSheet extends ConsumerWidget {
  const LanguageBottomSheet({super.key});

  static Future<void> show(BuildContext context) {
    return AppBottomSheet.show(
      context: context,
      title:
          AppLocalizations.of(context)?.settingsChangeLanguage ??
          'Change Language',
      confirmText: AppLocalizations.of(context)?.confirm ?? 'CONFIRM',
      onConfirm: () {
        Navigator.of(context).pop();
      },
      child: const LanguageBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentLocale = ref.watch(localeProvider);
    final locales = [
      {'code': 'en', 'name': 'English', 'nativeName': 'English'},
      {'code': 'tr', 'name': 'Turkish', 'nativeName': 'Türkçe'},
    ];

    return Column(
      children: locales.map((locale) {
        final localeObj = Locale(locale['code']!);
        final isSelected = currentLocale.languageCode == locale['code'];
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: GestureDetector(
            onTap: () {
              ref.read(localeProvider.notifier).setLocale(localeObj);
              Navigator.of(context).pop();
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
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          locale['nativeName']!,
                          style: AppTextStyles.bodyLarge.copyWith(
                            fontWeight: isSelected
                                ? FontWeight.w600
                                : FontWeight.w400,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          locale['name']!,
                          style: AppTextStyles.bodySmall.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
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
