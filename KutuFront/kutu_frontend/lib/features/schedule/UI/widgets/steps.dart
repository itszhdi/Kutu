import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kutu_frontend/core/utils/category_localizer.dart';
import '../../domain/entities/daily_step.dart';

class StepProductCard extends StatefulWidget {
  final DailyStep step;
  final VoidCallback onToggle;
  final VoidCallback onDelete;
  final VoidCallback? onReplace;

  const StepProductCard({
    super.key,
    required this.step,
    required this.onToggle,
    required this.onDelete,
    this.onReplace,
  });

  @override
  State<StepProductCard> createState() => _StepProductCardState();
}

class _StepProductCardState extends State<StepProductCard> {
  bool _isActionMode = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: () {
        setState(() {
          _isActionMode = true;
        });
      },
      onTap: () {
        if (_isActionMode) {
          setState(() {
            _isActionMode = false;
          });
        } else {
          widget.onToggle();
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(5.0),
          border: Border.all(
            color: widget.step.isCompleted && !_isActionMode
                ? Theme.of(context).colorScheme.onSurface
                : Colors.transparent,
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.05),
              blurRadius: 8,
              spreadRadius: 1,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                children: [
                  Positioned.fill(
                    child: ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(5.0),
                      ),
                      child: widget.step.imageUrl.isNotEmpty
                          ? Image.network(
                              widget.step.imageUrl,
                              fit: BoxFit.cover,
                              loadingBuilder:
                                  (context, child, loadingProgress) {
                                    if (loadingProgress == null) return child;
                                    return Center(
                                      child: CircularProgressIndicator(
                                        color: Theme.of(
                                          context,
                                        ).colorScheme.onSurface,
                                      ),
                                    );
                                  },
                              errorBuilder: (context, error, stackTrace) {
                                return Center(
                                  child: Icon(
                                    Icons.image_not_supported,
                                    size: 40,
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.outline,
                                  ),
                                );
                              },
                            )
                          : Center(
                              child: Icon(
                                Icons.image_not_supported,
                                size: 40,
                                color: Theme.of(context).colorScheme.outline,
                              ),
                            ),
                    ),
                  ),
                  if (!_isActionMode) ...[
                    // Чекбокс
                    Positioned(
                      top: 8,
                      right: 8,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: widget.step.isCompleted
                              ? Theme.of(context).colorScheme.onSurface
                              : Theme.of(context).colorScheme.surface,
                          border: Border.all(
                            color: widget.step.isCompleted
                                ? Theme.of(context).colorScheme.onSurface
                                : Theme.of(
                                    context,
                                  ).colorScheme.outline.withOpacity(0.4),
                            width: 1.5,
                          ),
                        ),
                        child: widget.step.isCompleted
                            ? Icon(
                                Icons.check,
                                size: 16,
                                color: Theme.of(context).colorScheme.surface,
                              )
                            : null,
                      ),
                    ),

                    // Кнопка Инфо
                    Positioned(
                      top: 8,
                      left: 8,
                      child: GestureDetector(
                        onTap: () {
                          context.pushNamed(
                            'step-instruction',
                            pathParameters: {
                              'categoryName': widget.step.stepName,
                            },
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: Theme.of(
                              context,
                            ).colorScheme.surface.withOpacity(0.8),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.info_outline_rounded,
                            size: 18,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),
                      ),
                    ),
                  ],
                  if (_isActionMode) ...[
                    Positioned.fill(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Theme.of(
                            context,
                          ).colorScheme.onSurface.withOpacity(0.15),
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(5.0),
                          ),
                        ),
                      ),
                    ),

                    // Кнопки по центру
                    Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Кнопка: Заменить (Слева)
                          GestureDetector(
                            onTap: () {
                              setState(() => _isActionMode = false);
                              widget.onReplace?.call();
                            },
                            child: Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Theme.of(context).colorScheme.primary,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.swap_horiz,
                                color: Theme.of(context).colorScheme.onPrimary,
                                size: 26,
                              ),
                            ),
                          ),

                          const SizedBox(width: 16),
                          // Кнопка: Удалить (Справа)
                          GestureDetector(
                            onTap: () {
                              setState(() => _isActionMode = false);
                              widget.onDelete();
                            },
                            child: Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Theme.of(
                                  context,
                                ).colorScheme.error, // Красный
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.delete_outline,
                                color: Theme.of(context).colorScheme.onError,
                                size: 26,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.step.title,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurface,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    localizeCategory(context, widget.step.stepName),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.outline,
                      fontSize: 12,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
