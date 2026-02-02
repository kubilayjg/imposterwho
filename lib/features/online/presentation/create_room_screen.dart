import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:imposter_who/core/theme/app_colors.dart';
import 'package:imposter_who/core/theme/app_text_styles.dart';
import 'package:imposter_who/l10n/app_localizations.dart';
import 'package:imposter_who/shared/models/category.dart';
import 'package:imposter_who/shared/providers/game_providers.dart';
import 'package:imposter_who/shared/providers/online_providers.dart';
import 'package:imposter_who/shared/widgets/categories_bottom_sheet.dart';
import 'package:imposter_who/shared/widgets/imposter_count_bottom_sheet.dart';
import 'package:imposter_who/shared/widgets/section_card.dart';

class CreateRoomScreen extends ConsumerStatefulWidget {
  const CreateRoomScreen({super.key});

  @override
  ConsumerState<CreateRoomScreen> createState() => _CreateRoomScreenState();
}

class _CreateRoomScreenState extends ConsumerState<CreateRoomScreen> {
  final _nameController = TextEditingController(text: 'Host');
  bool _isCreating = false;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _createRoom() async {
    final settings = ref.read(gameSettingsProvider);
    if (settings.selectedCategories.isEmpty) {
      _showError(
        AppLocalizations.of(context)?.selectAtLeastOneCategory ??
            'Please select at least one category',
      );
      return;
    }

    if (_nameController.text.trim().isEmpty) {
      _showError('Please enter your name');
      return;
    }

    setState(() => _isCreating = true);

    try {
      final deviceId = await ref.read(deviceIdProvider.future);
      final roomService = ref.read(roomServiceProvider);

      final roomCode = await roomService.createRoom(
        hostId: deviceId,
        hostName: _nameController.text.trim(),
        category: settings.selectedCategories.first,
        liarCount: settings.liarCount,
      );

      for (int i = 0; i < 10; i++) {
        final room = await roomService.getRoom(roomCode);
        if (room != null) {
          ref.read(currentRoomCodeProvider.notifier).state = roomCode;
          if (mounted) {
            context.go('/online/lobby');
          }
          return;
        }
        await Future.delayed(const Duration(milliseconds: 200));
      }

      if (mounted) {
        _showError('Room created but could not verify. Please try again.');
      }
    } catch (e) {
      if (mounted) {
        _showError('Failed to create room: $e');
      }
    } finally {
      if (mounted) {
        setState(() => _isCreating = false);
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
    final settings = ref.watch(gameSettingsProvider);
    final locale = Localizations.localeOf(context).languageCode;
    final categoriesAsync = ref.watch(categoriesProvider(locale));

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildHeader(context, l10n),
                  const SizedBox(height: 24),
                  _buildNameSection(l10n),
                  const SizedBox(height: 16),
                  _buildCategoriesSection(
                    context,
                    l10n,
                    categoriesAsync,
                    settings.selectedCategories,
                  ),
                  const SizedBox(height: 16),
                  _buildImposterCountSection(context, l10n, settings),
                ],
              ),
            ),
            Positioned(
              left: 16,
              right: 16,
              bottom: 16,
              child: _buildCreateButton(l10n),
            ),
          ],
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
          l10n?.createRoom ?? 'CREATE ROOM',
          style: AppTextStyles.headlineMedium.copyWith(
            color: AppColors.textPrimary,
          ),
        ),
        const Spacer(),
        const SizedBox(width: 48),
      ],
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
          ),
        ],
      ),
    );
  }

  Widget _buildCategoriesSection(
    BuildContext context,
    AppLocalizations? l10n,
    AsyncValue<List<Category>> categoriesAsync,
    List<Category> selectedCategories,
  ) {
    return SectionCard(
      emoji: '🐔',
      title: l10n?.categories ?? 'CATEGORIES',
      onTap: () => CategoriesBottomSheet.show(context),
      content: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: selectedCategories.isEmpty
            ? [
                Text(
                  l10n?.selectAtLeastOneCategory ??
                      'Select at least one category',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textTertiary,
                  ),
                ),
              ]
            : selectedCategories.map((category) {
                final categoryName = l10n != null
                    ? _getCategoryName(l10n, category.nameKey)
                    : category.nameKey;
                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.chipBackground,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.chipBorder),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        category.emoji,
                        style: const TextStyle(fontSize: 14),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        categoryName,
                        style: AppTextStyles.labelMedium.copyWith(
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
      ),
    );
  }

  Widget _buildImposterCountSection(
    BuildContext context,
    AppLocalizations? l10n,
    settings,
  ) {
    return SectionCard(
      emoji: '🥷',
      title: l10n?.imposterCount ?? 'IMPOSTERS',
      onTap: () => ImposterCountBottomSheet.show(context),
      content: Text(
        '${settings.liarCount} Liar',
        style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textPrimary),
      ),
    );
  }

  Widget _buildCreateButton(AppLocalizations? l10n) {
    return GestureDetector(
      onTap: _isCreating ? null : _createRoom,
      child: Container(
        height: 64,
        decoration: BoxDecoration(
          color: _isCreating
              ? AppColors.startButtonGreen.withOpacity(0.5)
              : AppColors.startButtonGreen,
          borderRadius: BorderRadius.circular(32),
          boxShadow: _isCreating
              ? null
              : [
                  BoxShadow(
                    color: AppColors.startButtonGreen.withOpacity(0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (_isCreating)
              SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.textPrimary,
                ),
              )
            else
              Icon(Icons.add, color: AppColors.textPrimary, size: 28),
            const SizedBox(width: 8),
            Text(
              _isCreating
                  ? (l10n?.creating ?? 'CREATING...')
                  : (l10n?.createRoom ?? 'CREATE ROOM'),
              style: AppTextStyles.buttonLarge.copyWith(
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getCategoryName(AppLocalizations l10n, String nameKey) {
    switch (nameKey) {
      case 'dailyItems':
        return l10n.dailyItems;
      case 'famousPeople':
        return l10n.famousPeople;
      case 'foodAndDrinks':
        return l10n.foodAndDrinks;
      case 'animals':
        return l10n.animals;
      case 'brandsAndLogos':
        return l10n.brandsAndLogos;
      case 'colorsAndShapes':
        return l10n.colorsAndShapes;
      case 'countriesAndCities':
        return l10n.countriesAndCities;
      default:
        return nameKey;
    }
  }
}
