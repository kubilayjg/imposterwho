import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:imposter_who/core/theme/app_colors.dart';
import 'package:imposter_who/core/theme/app_text_styles.dart';
import 'package:imposter_who/l10n/app_localizations.dart';
import 'package:imposter_who/shared/providers/game_providers.dart';
import 'package:imposter_who/shared/providers/locale_provider.dart';

class RevealScreen extends ConsumerWidget {
  const RevealScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gameState = ref.watch(gameStateProvider);
    final l10n = AppLocalizations.of(context);

    ref.listen<Locale>(localeProvider, (previous, next) {
      if (previous != null && previous != next && gameState != null) {
        ref
            .read(gameStateProvider.notifier)
            .reloadWordForLocale(next.languageCode);
      }
    });

    if (gameState == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        context.go('/');
      });
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final liars = gameState.players
        .where((p) => gameState.liarIds.contains(p.id))
        .map((p) => p.name)
        .toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context, l10n),
            Expanded(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        l10n?.theImposter ?? 'IMPOSTERS:',
                        style: AppTextStyles.titleMedium.copyWith(
                          color: AppColors.textSecondary,
                          letterSpacing: 1,
                        ),
                      ).animate().fadeIn(duration: 300.ms),
                      const SizedBox(height: 8),
                      ...liars.asMap().entries.map((entry) {
                        final index = entry.key;
                        final name = entry.value;
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child:
                              Text(
                                    name,
                                    style: AppTextStyles.displaySmall.copyWith(
                                      color: AppColors.textPrimary,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  )
                                  .animate()
                                  .fadeIn(
                                    delay: (200 + index * 100).ms,
                                    duration: 400.ms,
                                  )
                                  .slideX(
                                    begin: -0.1,
                                    delay: (200 + index * 100).ms,
                                    duration: 400.ms,
                                  ),
                        );
                      }),
                      const SizedBox(height: 48),
                      Container(width: 200, height: 1, color: AppColors.divider)
                          .animate()
                          .fadeIn(delay: 500.ms, duration: 400.ms)
                          .scaleX(begin: 0, delay: 500.ms, duration: 400.ms),
                      const SizedBox(height: 48),
                      Text(
                        l10n?.secretWord ?? 'WORD:',
                        style: AppTextStyles.titleMedium.copyWith(
                          color: AppColors.textSecondary,
                          letterSpacing: 1,
                        ),
                      ).animate().fadeIn(delay: 700.ms, duration: 300.ms),
                      const SizedBox(height: 8),
                      Text(
                            gameState.secretWord,
                            style: AppTextStyles.displaySmall.copyWith(
                              color: AppColors.error,
                              fontWeight: FontWeight.w700,
                            ),
                            textAlign: TextAlign.center,
                          )
                          .animate()
                          .fadeIn(delay: 800.ms, duration: 400.ms)
                          .scale(
                            begin: const Offset(0.8, 0.8),
                            delay: 800.ms,
                            duration: 400.ms,
                          ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () async {
                            await ref
                                .read(gameStateProvider.notifier)
                                .restartWithSameSettings();
                            if (context.mounted) {
                              context.go('/player-card');
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: AppColors.onPrimary,
                            padding: const EdgeInsets.symmetric(vertical: 18),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.refresh, size: 24),
                              const SizedBox(width: 8),
                              Text(l10n?.redoRun ?? 'REDO RUN'),
                            ],
                          ),
                        ),
                      )
                      .animate()
                      .fadeIn(delay: 1000.ms, duration: 400.ms)
                      .slideY(begin: 0.2, delay: 1000.ms, duration: 400.ms),
                  const SizedBox(height: 12),
                  SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            ref.read(gameStateProvider.notifier).reset();
                            context.go('/');
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.startButtonGreen,
                            foregroundColor: AppColors.textPrimary,
                            padding: const EdgeInsets.symmetric(vertical: 18),
                          ),
                          child: Text(l10n?.newGame ?? 'NEW GAME'),
                        ),
                      )
                      .animate()
                      .fadeIn(delay: 1100.ms, duration: 400.ms)
                      .slideY(begin: 0.2, delay: 1100.ms, duration: 400.ms),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, AppLocalizations? l10n) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const SizedBox(width: 48),
          Column(
            children: [
              Text(
                l10n?.appTitle ?? 'IMPOSTER',
                style: AppTextStyles.appTitle.copyWith(
                  color: AppColors.textPrimary,
                  fontSize: 36,
                ),
              ),
              Transform.translate(
                offset: const Offset(0, -6),
                child: Text(
                  l10n?.appSubtitle ?? 'WHO?',
                  style: AppTextStyles.appSubtitle.copyWith(
                    color: AppColors.textPrimary,
                    fontSize: 32,
                  ),
                ),
              ),
            ],
          ),
          IconButton(
            onPressed: () {
              context.go('/');
            },
            icon: Icon(Icons.close, color: AppColors.textSecondary, size: 28),
          ),
        ],
      ),
    );
  }
}
