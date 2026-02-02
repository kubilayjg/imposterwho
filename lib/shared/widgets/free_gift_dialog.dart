import 'package:flutter/material.dart';
import 'package:imposter_who/core/theme/app_colors.dart';
import 'package:imposter_who/core/theme/app_text_styles.dart';
import 'package:imposter_who/l10n/app_localizations.dart';

class FreeGiftDialog extends StatelessWidget {
  final VoidCallback? onAccept;

  const FreeGiftDialog({super.key, this.onAccept});

  static Future<void> show(BuildContext context, {VoidCallback? onAccept}) {
    return showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.4),
      builder: (context) => FreeGiftDialog(onAccept: onAccept),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Dialog(
      insetPadding: const EdgeInsets.all(16),
      backgroundColor: const Color(0xFFFFF3E0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Align(
                alignment: Alignment.topRight,
                child: IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: Icon(Icons.close, color: AppColors.textSecondary),
                ),
              ),
              const SizedBox(height: 4),
              Text('🎁', style: const TextStyle(fontSize: 88)),
              const SizedBox(height: 12),
              Text(
                l10n?.giftTitle ?? 'A Gift Just For You!',
                textAlign: TextAlign.center,
                style: AppTextStyles.headlineLarge.copyWith(
                  color: AppColors.premiumAccent,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                l10n?.giftSubtitle ??
                    'Here is your free gift: Troll Mode is now unlocked!',
                textAlign: TextAlign.center,
                style: AppTextStyles.titleLarge.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                l10n?.giftBody ??
                    'If you want, you can also rate the app. We\'ll be forever grateful.',
                textAlign: TextAlign.center,
                style: AppTextStyles.bodyLarge.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    onAccept?.call();
                    Navigator.of(context).pop();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.premiumAccent,
                    foregroundColor: AppColors.onPrimary,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(28),
                    ),
                  ),
                  child: Text(
                    l10n?.giftAction ?? 'OPEN TROLL MODE',
                    style: AppTextStyles.labelLarge.copyWith(
                      color: AppColors.onPrimary,
                    ),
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
