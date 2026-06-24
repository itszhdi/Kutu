import 'dart:ui';
import 'package:flutter/material.dart';

class NavigationButton extends StatelessWidget {
  final VoidCallback onPressed;
  final IconData icon;
  final double iconSize;

  const NavigationButton({
    super.key,
    required this.onPressed,
    this.icon = Icons.arrow_back_ios_new,
    this.iconSize = 18,
  });

  @override
  Widget build(BuildContext context) {
    const double buttonSize = 40.0;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(buttonSize / 2),
        splashColor: Theme.of(context).colorScheme.surface.withOpacity(0.3),
        highlightColor: Theme.of(context).colorScheme.surface.withOpacity(0.1),
        child: Container(
          width: buttonSize,
          height: buttonSize,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(buttonSize / 2),
            boxShadow: [
              // Внешняя тень
              BoxShadow(
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withOpacity(0.15),
                blurRadius: 6,
                spreadRadius: 0,
                offset: const Offset(0, 4),
              ),
              BoxShadow(
                color: Theme.of(context).colorScheme.surface.withOpacity(0.2),
                blurRadius: 3,
                spreadRadius: -2,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(buttonSize / 2),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
              child: Container(
                decoration: BoxDecoration(
                  // Стеклянный градиент
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Theme.of(context).colorScheme.surface.withOpacity(0.25),
                      Theme.of(context).colorScheme.surface.withOpacity(0.1),
                    ],
                    stops: const [0.0, 1.0],
                  ),
                  borderRadius: BorderRadius.circular(buttonSize / 2),
                  // Граница со свечением
                  border: Border.all(
                    width: 1.5,
                    color: Theme.of(
                      context,
                    ).colorScheme.outline.withOpacity(0.2),
                  ),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(buttonSize / 2),
                    color: Theme.of(
                      context,
                    ).colorScheme.outline.withOpacity(0.15),
                  ),
                  child: Center(
                    child: Icon(
                      icon,
                      size: iconSize,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
