import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ScaffoldWithBottomNavBar extends StatelessWidget {
  const ScaffoldWithBottomNavBar({required this.navigationShell, Key? key})
    : super(key: key ?? const ValueKey('ScaffoldWithBottomNavBar'));

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: navigationShell,
      bottomNavigationBar: GlassBottomNavBar(
        currentIndex: navigationShell.currentIndex,
        onTap: (index) => _onTap(context, index),
      ),
    );
  }

  void _onTap(BuildContext context, int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }
}

class GlassBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const GlassBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // Размеры
    const double barHeight = 65;
    const double buttonSize = 65;

    return Padding(
      padding: const EdgeInsets.only(bottom: 25, left: 20, right: 20),
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.bottomCenter,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(40),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: Container(
                height: barHeight,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface.withOpacity(0.6),
                  borderRadius: BorderRadius.circular(40),
                  border: Border.all(
                    color: Theme.of(
                      context,
                    ).colorScheme.surface.withOpacity(0.2),
                    width: 1.5,
                  ),
                  boxShadow: [
                    // тень вокруг
                    BoxShadow(
                      color: Theme.of(
                        context,
                      ).colorScheme.onSurface.withOpacity(0.1),
                      blurRadius: 30,
                      spreadRadius: 10,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _NavBarIcon(
                      index: 0,
                      icon: Icons.hexagon_outlined,
                      isSelected: currentIndex == 0,
                      onTap: onTap,
                    ),
                    _NavBarIcon(
                      index: 1,
                      icon: Icons.search,
                      isSelected: currentIndex == 1,
                      onTap: onTap,
                    ),

                    const SizedBox(width: buttonSize),

                    _NavBarIcon(
                      index: 3,
                      icon: Icons.bubble_chart_outlined,
                      isSelected: currentIndex == 3,
                      onTap: onTap,
                    ),
                    _NavBarIcon(
                      index: 4,
                      icon: Icons.auto_graph_outlined,
                      isSelected: currentIndex == 4,
                      onTap: onTap,
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 15,
            child: _CenterNavBarButton(
              index: 2,
              icon: Icons.center_focus_weak_outlined,
              isSelected: currentIndex == 2,
              size: buttonSize,
              onTap: onTap,
            ),
          ),
        ],
      ),
    );
  }
}

class _NavBarIcon extends StatelessWidget {
  final int index;
  final IconData icon;
  final bool isSelected;
  final Function(int) onTap;

  const _NavBarIcon({
    required this.index,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onTap(index),
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 50,
        height: double.infinity,
        child: Icon(
          icon,
          color: isSelected
              ? Theme.of(context).colorScheme.onSurface
              : Theme.of(context).colorScheme.outline,
          size: 28,
        ),
      ),
    );
  }
}

class _CenterNavBarButton extends StatelessWidget {
  final int index;
  final IconData icon;
  final bool isSelected;
  final double size;
  final Function(int) onTap;

  const _CenterNavBarButton({
    required this.index,
    required this.icon,
    required this.isSelected,
    required this.size,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onTap(index),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.onSurface,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Icon(
          icon,
          color: Theme.of(context).colorScheme.surface,
          size: 32,
        ),
      ),
    );
  }
}
