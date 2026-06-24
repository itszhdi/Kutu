import 'package:flutter/material.dart';
import 'package:kutu_frontend/core/utils/category_localizer.dart';
import 'package:kutu_frontend/features/schedule/UI/bloc/care/care_bloc.dart';
import 'package:kutu_frontend/features/schedule/domain/entities/care_item_entity.dart';
import 'package:kutu_frontend/generated/l10n.dart';

class ConflictDialog extends StatelessWidget {
  final CareHasConflict state;
  final CareBloc careBloc;
  final VoidCallback onGoToSearch;

  const ConflictDialog({
    super.key,
    required this.state,
    required this.careBloc,
    required this.onGoToSearch,
  });

  static const Set<String> _mandatoryCategories = {
    'Очищение',
    'Тонизирование',
    'Увлажнение',
    'Защита от солнца (SPF)',
  };

  // Returns: 'replace' | 'deleteOptionals' | 'findAnother'
  String _classify(List<CareItemEntity> items) {
    if (items.length == 1) return 'replace';
    final anyMandatory = items.any(
      (i) => _mandatoryCategories.contains(i.cosmetic.category),
    );
    if (!anyMandatory && items.length < 3) return 'deleteOptionals';
    return 'findAnother';
  }

  @override
  Widget build(BuildContext context) {
    final conflictingItems = state.currentCareItems
        .where((i) => state.conflictingProductNames.contains(i.cosmetic.productName))
        .toList();

    if (conflictingItems.isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(state.message)),
        );
      });
      return const SizedBox.shrink();
    }

    final mode = _classify(conflictingItems);

    return Dialog(
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 25, 20, 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 30),
                    child: Text(
                      S.of(context).conflictDialogTitle,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    state.message,
                    style: TextStyle(
                      fontSize: 16,
                      color: Theme.of(context).colorScheme.outline,
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    height: 192,
                    child: ListView.separated(
                      itemCount: conflictingItems.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                      itemBuilder: (_, index) {
                        return _buildItemRow(context, conflictingItems[index], mode);
                      },
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildActionArea(context, conflictingItems, mode),
                ],
              ),
            ),
            Positioned(
              top: 8,
              right: 8,
              child: IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.close, size: 20),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                visualDensity: VisualDensity.compact,
                color: Theme.of(context).colorScheme.outline,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildItemRow(BuildContext context, CareItemEntity item, String mode) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Theme.of(context).colorScheme.outline.withOpacity(0.08),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(8),
              bottomLeft: Radius.circular(8),
            ),
            child: Image.network(
              item.cosmetic.photo,
              width: 80,
              height: 90,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                width: 80,
                height: 90,
                color: Theme.of(context).colorScheme.outline.withOpacity(0.2),
                child: Icon(
                  Icons.image_not_supported_outlined,
                  color: Theme.of(context).colorScheme.outline,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.cosmetic.productName,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  localizeCategory(context, item.cosmetic.category),
                  style: TextStyle(
                    fontSize: 12,
                    color: Theme.of(context).colorScheme.outline,
                  ),
                ),
              ],
            ),
          ),
          if (mode == 'replace')
            IconButton(
              onPressed: () {
                Navigator.of(context).pop();
                if (state.pendingCosmeticId != null) {
                  careBloc.add(AddCareItemEvent(
                    cosmeticId: state.pendingCosmeticId!,
                    replaceCareId: item.careId,
                  ));
                } else if (state.pendingUserCosmeticId != null) {
                  careBloc.add(AddUserCosmeticToCareEvent(
                    userCosmeticId: state.pendingUserCosmeticId!,
                    replaceCareId: item.careId,
                  ));
                }
              },
              icon: Icon(
                Icons.swap_horiz,
                color: Theme.of(context).colorScheme.onSurface,
              ),
              tooltip: S.of(context).replaceTooltip,
            ),
        ],
      ),
    );
  }

  Widget _buildActionArea(
    BuildContext context,
    List<CareItemEntity> conflictingItems,
    String mode,
  ) {
    if (mode == 'replace') {
      return SizedBox(
        width: double.infinity,
        child: TextButton(
          onPressed: () {
            Navigator.of(context).pop();
            onGoToSearch();
          },
          child: Text(S.of(context).findAnotherProduct),
        ),
      );
    }

    if (mode == 'deleteOptionals') {
      final careIds = conflictingItems.map((i) => i.careId).toList();
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              careBloc.add(DeleteConflictingAndAddEvent(
                conflictingCareIds: careIds,
                cosmeticId: state.pendingCosmeticId,
                userCosmeticId: state.pendingUserCosmeticId,
              ));
            },
            child: Text(S.of(context).deleteConflictingAndAdd),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              onGoToSearch();
            },
            child: Text(S.of(context).findAnotherProduct),
          ),
        ],
      );
    }

    // mode == 'findAnother'
    return SizedBox(
      width: double.infinity,
      child: TextButton(
        onPressed: () {
          Navigator.of(context).pop();
          onGoToSearch();
        },
        child: Text(S.of(context).findAnotherProduct),
      ),
    );
  }
}
