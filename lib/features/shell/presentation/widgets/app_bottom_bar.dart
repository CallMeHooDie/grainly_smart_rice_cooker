import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:grainly/core/constants/app_strings.dart';
import 'package:grainly/core/theme/app_spaces.dart';
import 'package:grainly/core/theme/theme_extensions.dart';
import 'package:grainly/core/widgets/glow_button.dart';

class _NavItem {
  const _NavItem(this.icon, this.activeIcon, this.label);

  final IconData icon;
  final IconData activeIcon;
  final String label;
}

class AppBottomBar extends StatelessWidget {
  const AppBottomBar({
    super.key,
    required this.currentIndex,
    required this.onTabSelected,
    required this.onCookTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTabSelected;
  final VoidCallback onCookTap;

  static const double _barHeight = 72;
  static const double _lift = 28;

  static const List<_NavItem> _items = [
    _NavItem(Icons.home_rounded, Icons.home_rounded, AppStrings.navHome),
    _NavItem(
      Icons.restaurant_menu_rounded,
      Icons.restaurant_menu_rounded,
      AppStrings.navPrograms,
    ),
    _NavItem(
      Icons.bar_chart_rounded,
      Icons.bar_chart_rounded,
      AppStrings.navActivity,
    ),
    _NavItem(
      Icons.settings_outlined,
      Icons.settings_rounded,
      AppStrings.navSettings,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final scheme = context.colors;
    final sp = context.sp;

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(sp.lg, 0, sp.lg, sp.md),
        child: SizedBox(
          height: _barHeight + _lift,
          child: Stack(
            alignment: Alignment.bottomCenter,
            clipBehavior: Clip.none,
            children: [
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: Material(
                  color: scheme.surfaceContainerHigh,
                  elevation: 10,
                  shadowColor: Colors.black,
                  surfaceTintColor: Colors.transparent,
                  borderRadius: BorderRadius.circular(32),
                  child: SizedBox(
                    height: _barHeight,
                    child: Row(
                      children: [
                        _tab(context, 0),
                        _tab(context, 1),
                        const SizedBox(width: 84),
                        _tab(context, 2),
                        _tab(context, 3),
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 0,
                child: GlowButton(
                  size: 64,
                  icon: Icons.rice_bowl_rounded,
                  label: AppStrings.startCooking,
                  onPressed: onCookTap,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tab(BuildContext context, int index) {
    final scheme = context.colors;
    final item = _items[index];
    final selected = currentIndex == index;

    return Expanded(
      child: Semantics(
        button: true,
        selected: selected,
        label: item.label,
        child: InkResponse(
          radius: 32,
          onTap: () {
            HapticFeedback.selectionClick();
            onTabSelected(index);
          },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                selected ? item.activeIcon : item.icon,
                size: 26,
                color: selected ? scheme.onSurface : scheme.onSurfaceVariant,
              ),
              context.sp.xs.h,
              AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                width: 16,
                height: 4,
                decoration: BoxDecoration(
                  color: selected ? scheme.secondary : Colors.transparent,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
