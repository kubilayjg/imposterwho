import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:imposter_who/core/theme/app_colors.dart';
import 'package:imposter_who/core/theme/app_text_styles.dart';
import 'package:imposter_who/l10n/app_localizations.dart';
import 'package:imposter_who/shared/models/player_role.dart';
import 'package:imposter_who/shared/providers/game_providers.dart';
import 'package:imposter_who/shared/providers/locale_provider.dart';

class PlayerCardScreen extends ConsumerStatefulWidget {
  const PlayerCardScreen({super.key});

  @override
  ConsumerState<PlayerCardScreen> createState() => _PlayerCardScreenState();
}

class _PlayerCardScreenState extends ConsumerState<PlayerCardScreen>
    with TickerProviderStateMixin {
  bool _hasViewedCard = false;
  late AnimationController _flipController;
  late Animation<double> _flipAnimation;
  int? _lastPlayerIndex;

  @override
  void initState() {
    super.initState();
    _flipController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );
    _flipAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _flipController, curve: Curves.easeOutBack),
    );
  }

  @override
  void dispose() {
    _flipController.dispose();
    super.dispose();
  }

  void _onHoldStart() {
    HapticFeedback.mediumImpact();
    _flipController.forward();
  }

  void _onHoldEnd() {
    _flipController.reverse();
    setState(() {
      _hasViewedCard = true;
    });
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

    if (_lastPlayerIndex != null &&
        _lastPlayerIndex != gameState.currentPlayerIndex) {
      _hasViewedCard = false;
      _flipController.value = 0;
    }
    _lastPlayerIndex = gameState.currentPlayerIndex;

    final currentPlayer = gameState.currentPlayer;
    if (currentPlayer == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        context.go('/discussion');
      });
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final isLiar = currentPlayer.role == PlayerRole.liar;
    final playerIndex = gameState.currentPlayerIndex;
    final playerColor = AppColors
        .playerCardColors[playerIndex % AppColors.playerCardColors.length];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: _buildFlipCard(
                  context,
                  l10n,
                  currentPlayer.name,
                  isLiar,
                  playerColor,
                  gameState.secretWord,
                  gameState.liarHintEnabled ? gameState.liarHint : null,
                ),
              ),
            ),
            _buildNextButton(context, l10n, gameState),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final l10n = AppLocalizations.of(context);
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
            onPressed: () => _showExitConfirmation(context, l10n),
            icon: Icon(Icons.close, color: AppColors.textSecondary, size: 28),
          ),
        ],
      ),
    );
  }

  Widget _buildFlipCard(
    BuildContext context,
    AppLocalizations? l10n,
    String playerName,
    bool isLiar,
    Color playerColor,
    String secretWord,
    String? liarHint,
  ) {
    return GestureDetector(
      onLongPressStart: (_) => _onHoldStart(),
      onLongPressEnd: (_) => _onHoldEnd(),
      onLongPressCancel: () => _onHoldEnd(),
      child: AnimatedBuilder(
        animation: _flipAnimation,
        builder: (context, child) {
          final angle = _flipAnimation.value * math.pi;
          final isShowingBack = angle > math.pi / 2;

          return Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001)
              ..rotateY(angle),
            child: isShowingBack
                ? Transform(
                    alignment: Alignment.center,
                    transform: Matrix4.identity()..rotateY(math.pi),
                    child: _buildCardBack(
                      context,
                      l10n,
                      playerName,
                      isLiar,
                      playerColor,
                      secretWord,
                      liarHint,
                    ),
                  )
                : _buildCardFront(
                    context,
                    l10n,
                    playerName,
                    isLiar,
                    playerColor,
                  ),
          );
        },
      ),
    );
  }

  Widget _buildCardFront(
    BuildContext context,
    AppLocalizations? l10n,
    String playerName,
    bool isLiar,
    Color playerColor,
  ) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: isLiar ? AppColors.imposterCardCyan : playerColor,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: (isLiar ? AppColors.imposterCardCyan : playerColor)
                .withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            playerName.toUpperCase(),
            style: AppTextStyles.displayMedium.copyWith(
              color: AppColors.textPrimary,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Text(
            l10n?.dontTellWord ?? "Don't tell the word to other players.",
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textPrimary.withOpacity(0.7),
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 48),
          Icon(
            Icons.touch_app_outlined,
            size: 48,
            color: AppColors.textPrimary.withOpacity(0.5),
          ),
          const SizedBox(height: 12),
          Text(
            l10n?.holdToReveal ?? 'HOLD TO REVEAL',
            style: AppTextStyles.titleMedium.copyWith(
              color: AppColors.textPrimary,
              letterSpacing: 1,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCardBack(
    BuildContext context,
    AppLocalizations? l10n,
    String playerName,
    bool isLiar,
    Color playerColor,
    String secretWord,
    String? liarHint,
  ) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: isLiar ? AppColors.imposterCardCyan : playerColor,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: (isLiar ? AppColors.imposterCardCyan : playerColor)
                .withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            playerName.toUpperCase(),
            style: AppTextStyles.displayMedium.copyWith(
              color: AppColors.textPrimary,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          if (isLiar) ...[
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 32),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.textPrimary, width: 3),
              ),
              child: Text(
                l10n?.youAreImposter ?? 'YOU ARE THE LIAR!',
                style: AppTextStyles.headlineMedium.copyWith(
                  color: AppColors.error,
                  fontWeight: FontWeight.w900,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            if (liarHint != null) ...[
              const SizedBox(height: 24),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 32),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Text(
                      '💡 ${l10n?.hint ?? "HINT"}',
                      style: AppTextStyles.labelMedium.copyWith(
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      liarHint.toUpperCase(),
                      style: AppTextStyles.titleLarge.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w700,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ],
          ] else
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 32),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.textPrimary, width: 3),
              ),
              child: Text(
                secretWord,
                style: AppTextStyles.headlineLarge.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w700,
                ),
                textAlign: TextAlign.center,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildNextButton(
    BuildContext context,
    AppLocalizations? l10n,
    gameState,
  ) {
    final isLastPlayer =
        gameState.currentPlayerIndex >= gameState.players.length - 1;

    return Padding(
      padding: const EdgeInsets.all(24),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: _hasViewedCard
              ? () {
                  if (isLastPlayer) {
                    ref.read(gameStateProvider.notifier).nextPlayer();
                    context.go('/discussion');
                  } else {
                    ref.read(gameStateProvider.notifier).nextPlayer();
                  }
                }
              : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: AppColors.onPrimary,
            disabledBackgroundColor: AppColors.primary.withOpacity(0.3),
            disabledForegroundColor: AppColors.onPrimary.withOpacity(0.5),
            padding: const EdgeInsets.symmetric(vertical: 18),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.skip_next, size: 24),
              const SizedBox(width: 8),
              Text(
                isLastPlayer
                    ? (l10n?.startDiscussion ?? 'START DISCUSSION')
                    : (l10n?.nextPlayer ?? 'NEXT PLAYER'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showExitConfirmation(BuildContext context, AppLocalizations? l10n) {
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
