import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:imposter_who/core/theme/app_colors.dart';
import 'package:imposter_who/core/theme/app_text_styles.dart';
import 'package:imposter_who/l10n/app_localizations.dart';
import 'package:imposter_who/shared/providers/game_providers.dart';

class PlayersBottomSheet extends ConsumerStatefulWidget {
  const PlayersBottomSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: true,
      enableDrag: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const PlayersBottomSheet(),
    );
  }

  @override
  ConsumerState<PlayersBottomSheet> createState() => _PlayersBottomSheetState();
}

class _PlayersBottomSheetState extends ConsumerState<PlayersBottomSheet> {
  final TextEditingController _addController = TextEditingController();
  final FocusNode _addFocusNode = FocusNode();
  int? _editingIndex;
  final List<TextEditingController> _editControllers = [];

  @override
  void dispose() {
    _addController.dispose();
    _addFocusNode.dispose();
    for (final controller in _editControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final players = ref.watch(gameSettingsProvider).players;

    while (_editControllers.length < players.length) {
      _editControllers.add(TextEditingController());
    }
    while (_editControllers.length > players.length) {
      _editControllers.removeLast().dispose();
    }

    for (int i = 0; i < players.length; i++) {
      if (_editingIndex != i) {
        _editControllers[i].text = players[i].name;
      }
    }

    final screenHeight = MediaQuery.of(context).size.height;
    final keyboardHeight = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.only(bottom: keyboardHeight),
      child: Container(
        constraints: BoxConstraints(maxHeight: screenHeight * 0.85),
        decoration: const BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 12),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.divider,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              l10n?.editPlayers ?? 'EDIT PLAYERS',
              style: AppTextStyles.headlineSmall.copyWith(
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              l10n?.playerRange ?? '3-20 players',
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              l10n?.tapToEdit ?? 'Tap a name to edit',
              style: AppTextStyles.bodySmall.copyWith(
                color: AppColors.textTertiary,
              ),
            ),
            const SizedBox(height: 24),
            Flexible(
              child: ListView.builder(
                shrinkWrap: true,
                padding: const EdgeInsets.symmetric(horizontal: 24),
                itemCount: players.length,
                itemBuilder: (context, index) {
                  final player = players[index];
                  final isEditing = _editingIndex == index;

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                _editingIndex = index;
                                _editControllers[index].text = player.name;
                                _editControllers[index].selection =
                                    TextSelection(
                                      baseOffset: 0,
                                      extentOffset: player.name.length,
                                    );
                              });
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 16,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.surface,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: isEditing
                                      ? AppColors.primary
                                      : AppColors.cardBorder,
                                  width: isEditing ? 2 : 1,
                                ),
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.edit_outlined,
                                    size: 20,
                                    color: AppColors.textTertiary,
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: isEditing
                                        ? TextField(
                                            controller: _editControllers[index],
                                            autofocus: true,
                                            style: AppTextStyles.bodyLarge,
                                            textInputAction:
                                                TextInputAction.done,
                                            decoration: const InputDecoration(
                                              border: InputBorder.none,
                                              isDense: true,
                                              contentPadding: EdgeInsets.zero,
                                              filled: false,
                                            ),
                                            onSubmitted: (value) {
                                              _savePlayer(index, value);
                                            },
                                            onTapOutside: (_) {
                                              _savePlayer(
                                                index,
                                                _editControllers[index].text,
                                              );
                                            },
                                          )
                                        : Text(
                                            player.name,
                                            style: AppTextStyles.bodyLarge,
                                          ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        if (players.length > 3) ...[
                          const SizedBox(width: 12),
                          GestureDetector(
                            onTap: () {
                              ref
                                  .read(gameSettingsProvider.notifier)
                                  .removePlayer(player.id);
                            },
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              child: const Icon(
                                Icons.close,
                                size: 24,
                                color: AppColors.deleteRed,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  );
                },
              ),
            ),
            if (players.length < 20) ...[
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppColors.confirmYellow,
                      width: 2,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.person_add_outlined,
                        size: 20,
                        color: AppColors.confirmYellow,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextField(
                          controller: _addController,
                          focusNode: _addFocusNode,
                          style: AppTextStyles.bodyLarge,
                          textInputAction: TextInputAction.done,
                          decoration: InputDecoration(
                            hintText: l10n?.addPlayerHint ?? 'Add player name',
                            hintStyle: AppTextStyles.bodyLarge.copyWith(
                              color: AppColors.textTertiary,
                            ),
                            border: InputBorder.none,
                            isDense: true,
                            contentPadding: EdgeInsets.zero,
                            filled: false,
                          ),
                          onSubmitted: (name) {
                            _addPlayer(name);
                            _addFocusNode.requestFocus();
                          },
                        ),
                      ),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: () => _addPlayer(_addController.text),
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: AppColors.confirmYellow,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(
                            Icons.add,
                            size: 24,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
            const SizedBox(height: 16),
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: AppColors.onPrimary,
                      padding: const EdgeInsets.symmetric(vertical: 18),
                    ),
                    child: Text(l10n?.confirm ?? 'CONFIRM'),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _savePlayer(int index, String value) {
    final players = ref.read(gameSettingsProvider).players;
    if (value.trim().isNotEmpty && index < players.length) {
      ref
          .read(gameSettingsProvider.notifier)
          .updatePlayer(players[index].id, value.trim());
    }
    setState(() {
      _editingIndex = null;
    });
  }

  void _addPlayer(String name) {
    if (name.trim().isNotEmpty) {
      ref.read(gameSettingsProvider.notifier).addPlayer(name.trim());
      _addController.clear();
    }
  }
}
