import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:imposter_who/core/theme/app_colors.dart';
import 'package:imposter_who/core/theme/app_text_styles.dart';
import 'package:imposter_who/l10n/app_localizations.dart';
import 'package:imposter_who/shared/providers/online_providers.dart';

class JoinRoomScreen extends ConsumerStatefulWidget {
  const JoinRoomScreen({super.key});

  @override
  ConsumerState<JoinRoomScreen> createState() => _JoinRoomScreenState();
}

class _JoinRoomScreenState extends ConsumerState<JoinRoomScreen> {
  final _codeController = TextEditingController();
  final _nameController = TextEditingController();
  bool _isJoining = false;

  @override
  void dispose() {
    _codeController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _joinRoom() async {
    final code = _codeController.text.trim().toUpperCase();
    final name = _nameController.text.trim();

    if (code.length != 6) {
      _showError(
        AppLocalizations.of(context)?.invalidRoomCode ??
            'Please enter a valid 6-character room code',
      );
      return;
    }

    if (name.isEmpty) {
      _showError('Please enter your name');
      return;
    }

    setState(() => _isJoining = true);

    try {
      final deviceId = await ref.read(deviceIdProvider.future);
      final roomService = ref.read(roomServiceProvider);

      final success = await roomService.joinRoom(
        roomCode: code,
        playerId: deviceId,
        playerName: name,
      );

      if (!success) {
        if (mounted) {
          _showError(
            AppLocalizations.of(context)?.roomNotFound ??
                'Room not found or game already started',
          );
        }
        return;
      }

      for (int i = 0; i < 10; i++) {
        final room = await roomService.getRoom(code);
        if (room != null && room.players.any((p) => p.id == deviceId)) {
          ref.read(currentRoomCodeProvider.notifier).state = code;
          if (mounted) {
            context.go('/online/lobby');
          }
          return;
        }
        await Future.delayed(const Duration(milliseconds: 200));
      }

      if (mounted) {
        _showError('Joined but could not verify. Please try again.');
      }
    } catch (e) {
      if (mounted) {
        _showError('Failed to join room: $e');
      }
    } finally {
      if (mounted) {
        setState(() => _isJoining = false);
      }
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: AppColors.error),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight - 32,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildHeader(context, l10n),
                    const SizedBox(height: 24),
                    _buildCodeSection(l10n),
                    const SizedBox(height: 24),
                    _buildNameSection(l10n),
                    const SizedBox(height: 24),
                    _buildJoinButton(l10n),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, AppLocalizations? l10n) {
    return Row(
      children: [
        IconButton(
          onPressed: () => context.go('/online'),
          icon: Icon(Icons.arrow_back, color: AppColors.textPrimary),
        ),
        const Spacer(),
        Text(
          l10n?.joinRoom ?? 'JOIN ROOM',
          style: AppTextStyles.headlineMedium.copyWith(
            color: AppColors.textPrimary,
          ),
        ),
        const Spacer(),
        const SizedBox(width: 48),
      ],
    );
  }

  Widget _buildCodeSection(AppLocalizations? l10n) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        children: [
          Text('🎮', style: const TextStyle(fontSize: 48)),
          const SizedBox(height: 16),
          Text(
            l10n?.enterRoomCode ?? 'ENTER ROOM CODE',
            style: AppTextStyles.sectionTitle.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _codeController,
            textAlign: TextAlign.center,
            textCapitalization: TextCapitalization.characters,
            style: AppTextStyles.displaySmall.copyWith(
              letterSpacing: 8,
              color: AppColors.textPrimary,
            ),
            decoration: InputDecoration(
              hintText: '------',
              hintStyle: AppTextStyles.displaySmall.copyWith(
                letterSpacing: 8,
                color: AppColors.textTertiary,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 16,
              ),
            ),
            inputFormatters: [
              LengthLimitingTextInputFormatter(6),
              FilteringTextInputFormatter.allow(RegExp(r'[A-Za-z0-9]')),
              TextInputFormatter.withFunction((oldValue, newValue) {
                return newValue.copyWith(text: newValue.text.toUpperCase());
              }),
            ],
            onChanged: (_) => setState(() {}),
          ),
        ],
      ),
    );
  }

  Widget _buildNameSection(AppLocalizations? l10n) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('👤', style: const TextStyle(fontSize: 20)),
              const SizedBox(width: 8),
              Text(
                l10n?.yourName ?? 'YOUR NAME',
                style: AppTextStyles.sectionTitle.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _nameController,
            decoration: InputDecoration(
              hintText: l10n?.enterYourName ?? 'Enter your name',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
            ),
            inputFormatters: [LengthLimitingTextInputFormatter(20)],
            onChanged: (_) => setState(() {}),
          ),
        ],
      ),
    );
  }

  Widget _buildJoinButton(AppLocalizations? l10n) {
    final isValid =
        _codeController.text.length == 6 && _nameController.text.isNotEmpty;

    return GestureDetector(
      onTap: _isJoining || !isValid ? null : _joinRoom,
      child: Container(
        height: 64,
        decoration: BoxDecoration(
          color: isValid && !_isJoining
              ? AppColors.confirmYellow
              : AppColors.confirmYellow.withOpacity(0.5),
          borderRadius: BorderRadius.circular(32),
          boxShadow: isValid && !_isJoining
              ? [
                  BoxShadow(
                    color: AppColors.confirmYellow.withOpacity(0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (_isJoining)
              SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.textPrimary,
                ),
              )
            else
              Icon(Icons.login, color: AppColors.textPrimary, size: 28),
            const SizedBox(width: 8),
            Text(
              _isJoining
                  ? (l10n?.joining ?? 'JOINING...')
                  : (l10n?.joinRoom ?? 'JOIN ROOM'),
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
