import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:imposter_who/core/theme/app_colors.dart';
import 'package:imposter_who/core/theme/app_text_styles.dart';
import 'package:imposter_who/l10n/app_localizations.dart';
import 'package:imposter_who/shared/providers/game_providers.dart';
import 'package:imposter_who/shared/providers/locale_provider.dart';

class DiscussionScreen extends ConsumerStatefulWidget {
  const DiscussionScreen({super.key});

  @override
  ConsumerState<DiscussionScreen> createState() => _DiscussionScreenState();
}

class _DiscussionScreenState extends ConsumerState<DiscussionScreen> {
  Timer? _timer;
  Duration _remainingTime = Duration.zero;
  bool _isTimerFinished = false;

  @override
  void initState() {
    super.initState();
    _initializeTimer();
  }

  void _initializeTimer() {
    final gameState = ref.read(gameStateProvider);
    if (gameState != null &&
        gameState.timeLimitEnabled &&
        gameState.timeLimit != null) {
      _remainingTime = gameState.timeLimit!;
      _startTimer();
    }
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingTime.inSeconds > 0) {
        setState(() {
          _remainingTime = _remainingTime - const Duration(seconds: 1);
        });
      } else {
        _timer?.cancel();
        setState(() {
          _isTimerFinished = true;
        });
        HapticFeedback.heavyImpact();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _formatTime(Duration duration) {
    final minutes = duration.inMinutes;
    final seconds = duration.inSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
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

    final discussionStarter = gameState.discussionStarter;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context, l10n, ref),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    if (gameState.timeLimitEnabled &&
                        gameState.timeLimit != null)
                      _buildTimerSection(context, l10n),
                    if (gameState.timeLimitEnabled &&
                        gameState.timeLimit != null)
                      const SizedBox(height: 24),
                    Text(
                          l10n?.gameStarted ??
                              "Game started! Start talking to catch the imposter.",
                          style: AppTextStyles.headlineMedium.copyWith(
                            color: AppColors.textPrimary,
                          ),
                          textAlign: TextAlign.center,
                        )
                        .animate()
                        .fadeIn(duration: 400.ms)
                        .slideY(begin: -0.1, duration: 400.ms),
                    const SizedBox(height: 16),
                    RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        children: [
                          WidgetSpan(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.startButtonGreen,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                discussionStarter.name,
                                style: AppTextStyles.titleMedium.copyWith(
                                  color: AppColors.textPrimary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                          TextSpan(
                            text:
                                ' ${l10n?.startsDiscussionSuffix ?? "starts the discussion!"}',
                            style: AppTextStyles.titleLarge.copyWith(
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ).animate().fadeIn(delay: 200.ms, duration: 400.ms),
                    const SizedBox(height: 32),
                    _buildRevealSection(context, l10n, ref),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: TextButton(
                onPressed: () {
                  ref.read(gameStateProvider.notifier).reset();
                  context.go('/');
                },
                child: Text(
                  l10n?.newGame ?? 'New Game',
                  style: AppTextStyles.labelLarge.copyWith(
                    color: AppColors.textSecondary,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimerSection(BuildContext context, AppLocalizations? l10n) {
    final isLowTime = _remainingTime.inSeconds <= 30;
    final timerColor = _isTimerFinished
        ? AppColors.error
        : isLowTime
        ? AppColors.premiumAccent
        : AppColors.startButtonGreen;

    return Container(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 32),
          decoration: BoxDecoration(
            color: timerColor.withOpacity(0.15),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: timerColor, width: 2),
          ),
          child: Column(
            children: [
              Text(
                _isTimerFinished
                    ? (l10n?.timeUp ?? 'TIME\'S UP!')
                    : (l10n?.timeRemaining ?? 'Time Remaining'),
                style: AppTextStyles.titleMedium.copyWith(
                  color: timerColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                _formatTime(_remainingTime),
                style: AppTextStyles.displayLarge.copyWith(
                  color: timerColor,
                  fontWeight: FontWeight.w700,
                  fontSize: 56,
                ),
              ),
            ],
          ),
        )
        .animate(
          onComplete: (controller) {
            if (isLowTime && !_isTimerFinished) {
              controller.repeat(reverse: true);
            }
          },
        )
        .fadeIn(duration: 400.ms)
        .scaleXY(
          begin: 1.0,
          end: isLowTime && !_isTimerFinished ? 1.02 : 1.0,
          duration: 500.ms,
          curve: Curves.easeInOut,
        );
  }

  Widget _buildHeader(
    BuildContext context,
    AppLocalizations? l10n,
    WidgetRef ref,
  ) {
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
            onPressed: () => _showExitConfirmation(context, l10n, ref),
            icon: Icon(Icons.close, color: AppColors.textSecondary, size: 28),
          ),
        ],
      ),
    );
  }

  Widget _buildRevealSection(
    BuildContext context,
    AppLocalizations? l10n,
    WidgetRef ref,
  ) {
    return GestureDetector(
          onTap: () => _showRevealConfirmation(context, l10n),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.cardBorder),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    l10n?.showImposter ?? 'SHOW IMPOSTER & WORD',
                    style: AppTextStyles.titleMedium.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
                Icon(Icons.chevron_right, color: AppColors.textTertiary),
              ],
            ),
          ),
        )
        .animate()
        .fadeIn(delay: 400.ms, duration: 400.ms)
        .slideY(begin: 0.1, delay: 400.ms, duration: 400.ms);
  }

  void _showRevealConfirmation(BuildContext context, AppLocalizations? l10n) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n?.showImposterTitle ?? 'Show Imposter & Word'),
        content: Text(
          l10n?.showImposterConfirm ??
              'Are you sure you want to show the imposter and word?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(l10n?.cancel ?? 'CANCEL'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              ref.read(gameStateProvider.notifier).reveal();
              context.go('/reveal');
            },
            child: Text(
              l10n?.yes ?? 'YES',
              style: TextStyle(color: AppColors.primary),
            ),
          ),
        ],
      ),
    );
  }

  void _showExitConfirmation(
    BuildContext context,
    AppLocalizations? l10n,
    WidgetRef ref,
  ) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n?.exitGame ?? 'Exit Game?'),
        content: Text(
          l10n?.exitGameConfirm ??
              'Are you sure you want to exit? Your progress will be lost.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(l10n?.cancel ?? 'CANCEL'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              ref.read(gameStateProvider.notifier).reset();
              context.go('/');
            },
            child: Text(
              l10n?.yes ?? 'YES',
              style: TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }
}
