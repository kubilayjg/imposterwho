import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:imposter_who/core/theme/app_colors.dart';
import 'package:imposter_who/core/theme/app_text_styles.dart';
import 'package:imposter_who/l10n/app_localizations.dart';
import 'package:imposter_who/shared/widgets/app_bottom_sheet.dart';
import 'package:imposter_who/shared/widgets/language_bottom_sheet.dart';
import 'package:share_plus/share_plus.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {
                      if (context.canPop()) {
                        context.pop();
                      } else {
                        context.go('/');
                      }
                    },
                    icon: Icon(Icons.arrow_back, color: AppColors.textPrimary),
                  ),
                  Expanded(
                    child: Text(
                      l10n?.settings ?? 'Settings',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.headlineSmall.copyWith(
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _SettingsGroup(
                      children: [
                        _SettingsItem(
                          title:
                              l10n?.settingsChangeLanguage ?? 'Change Language',
                          onTap: () => LanguageBottomSheet.show(context),
                        ),
                        _SettingsDivider(),
                        _SettingsItem(
                          title:
                              l10n?.settingsShareWithFriends ??
                              'Share with Friends',
                          onTap: () => _shareWithFriends(context),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _SettingsGroup(
                      children: [
                        _SettingsItem(
                          title: l10n?.settingsTerms ?? 'Terms of Use',
                          onTap: () => _showStub(context, l10n?.settingsTerms),
                        ),
                        _SettingsDivider(),
                        _SettingsItem(
                          title: l10n?.settingsPrivacy ?? 'Privacy',
                          onTap: () =>
                              _showStub(context, l10n?.settingsPrivacy),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _SettingsGroup(
                      children: [
                        _SettingsItem(
                          title:
                              l10n?.settingsRestorePurchases ??
                              'Restore Purchases',
                          onTap: () => _showStub(
                            context,
                            l10n?.settingsRestorePurchases,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Text(
                      l10n?.contactEmail ?? 'Email: team@imposterwho.com',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n?.settingsVersion ?? 'v1.0.20.37',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.textTertiary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _shareWithFriends(BuildContext context) {
    const shareText = 'Check out this awesome party game!';
    const shareLink = 'https://example.com/imposter-who';
    Share.share('$shareText $shareLink');
  }

  void _showStub(BuildContext context, String? title) {
    final l10n = AppLocalizations.of(context);
    AppBottomSheet.show(
      context: context,
      title: title ?? (l10n?.comingSoonTitle ?? 'Coming soon'),
      subtitle: l10n?.comingSoonSubtitle ?? 'Coming soon!',
      child: Column(
        children: [
          Icon(Icons.info_outline, size: 64, color: AppColors.textSecondary),
          const SizedBox(height: 16),
          Text(
            l10n?.comingSoonBody ?? 'This feature will be available soon.',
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

class _SettingsGroup extends StatelessWidget {
  final List<Widget> children;

  const _SettingsGroup({required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(children: children),
    );
  }
}

class _SettingsItem extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const _SettingsItem({required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        child: Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: AppTextStyles.bodyLarge.copyWith(
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            Icon(Icons.chevron_right, color: AppColors.textTertiary),
          ],
        ),
      ),
    );
  }
}

class _SettingsDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Divider(height: 1, color: AppColors.cardBorder);
  }
}
