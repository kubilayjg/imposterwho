import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:imposter_who/core/theme/app_colors.dart';
import 'package:imposter_who/core/theme/app_text_styles.dart';
import 'package:imposter_who/l10n/app_localizations.dart';

class OnlineMenuScreen extends StatelessWidget {
  const OnlineMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () => context.go('/'),
                    icon: Icon(Icons.arrow_back, color: AppColors.textPrimary),
                  ),
                ],
              ),
              const Spacer(),
              Column(
                children: [
                  Text(
                    l10n?.appTitle ?? 'IMPOSTER',
                    style: AppTextStyles.appTitle.copyWith(
                      color: AppColors.textPrimary,
                    ),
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
              ),
              const SizedBox(height: 48),
              _MenuButton(
                icon: Icons.add_circle_outline,
                label: l10n?.createRoom ?? 'CREATE ROOM',
                color: AppColors.startButtonGreen,
                onTap: () => context.go('/online/create'),
              ),
              const SizedBox(height: 16),
              _MenuButton(
                icon: Icons.login,
                label: l10n?.joinRoom ?? 'JOIN ROOM',
                color: AppColors.confirmYellow,
                onTap: () => context.go('/online/join'),
              ),
              const Spacer(flex: 2),
            ],
          ),
        ),
      ),
    );
  }
}

class _MenuButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _MenuButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.3),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: AppColors.textPrimary, size: 28),
            const SizedBox(width: 12),
            Text(
              label,
              style: AppTextStyles.buttonLarge.copyWith(
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
