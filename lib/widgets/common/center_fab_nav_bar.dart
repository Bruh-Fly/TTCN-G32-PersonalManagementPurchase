import 'package:animations/animations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../screens/add_expense_screen.dart';
import '../../theme/app_colors.dart';
import '../../utils/motion_utils.dart';

class CenterFabNavItem {
  final IconData icon;
  final IconData selectedIcon;
  final String label;

  const CenterFabNavItem({
    required this.icon,
    required this.selectedIcon,
    required this.label,
  });
}

/// Thanh điều hướng dưới 5 vị trí: [Tab 0] [Tab 1] (+) [Tab 2] [Tab 3].
/// Nút "+" tròn nổi nhẹ giữa thanh kèm vòng halo mờ, tôn trọng `viewPadding.bottom`
/// để không chồng lên thanh điều hướng hệ thống Android (3 nút hoặc cử chỉ).
class CenterFabNavBar extends StatelessWidget {
  static const double barHeight = 64;
  static const double fabSize = 56;
  static const double fabProtrusion = 16;

  final int selectedIndex;
  final List<CenterFabNavItem> items;
  final ValueChanged<int> onDestinationSelected;
  final String addTooltip;

  const CenterFabNavBar({
    super.key,
    required this.selectedIndex,
    required this.items,
    required this.onDestinationSelected,
    this.addTooltip = 'Thêm giao dịch',
  }) : assert(items.length == 4);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final colors = context.appColors;
    final bottomInset = MediaQuery.viewPaddingOf(context).bottom;
    final navBg = theme.navigationBarTheme.backgroundColor ?? scheme.surface;
    final indicatorColor =
        theme.navigationBarTheme.indicatorColor ??
        colors.brandYellow.withValues(alpha: 0.25);

    return Material(
      color: navBg,
      elevation: 3,
      shadowColor: scheme.shadow,
      surfaceTintColor: Colors.transparent,
      child: Padding(
        padding: EdgeInsets.only(bottom: bottomInset),
        child: SizedBox(
          height: barHeight,
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.topCenter,
            children: [
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    border: Border(
                      top: BorderSide(color: scheme.outlineVariant, width: 1),
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: _NavTabButton(
                          item: items[0],
                          selected: selectedIndex == 0,
                          indicatorColor: indicatorColor,
                          onTap: () => onDestinationSelected(0),
                        ),
                      ),
                      Expanded(
                        child: _NavTabButton(
                          item: items[1],
                          selected: selectedIndex == 1,
                          indicatorColor: indicatorColor,
                          onTap: () => onDestinationSelected(1),
                        ),
                      ),
                      const SizedBox(width: fabSize + 18),
                      Expanded(
                        child: _NavTabButton(
                          item: items[2],
                          selected: selectedIndex == 2,
                          indicatorColor: indicatorColor,
                          onTap: () => onDestinationSelected(2),
                        ),
                      ),
                      Expanded(
                        child: _NavTabButton(
                          item: items[3],
                          selected: selectedIndex == 3,
                          indicatorColor: indicatorColor,
                          onTap: () => onDestinationSelected(3),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: -fabProtrusion,
                child: _CenterAddButton(tooltip: addTooltip),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavTabButton extends StatelessWidget {
  final CenterFabNavItem item;
  final bool selected;
  final Color indicatorColor;
  final VoidCallback onTap;

  const _NavTabButton({
    required this.item,
    required this.selected,
    required this.indicatorColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final fg = selected ? scheme.onSurface : scheme.onSurfaceVariant;

    return Semantics(
      button: true,
      selected: selected,
      label: item.label,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 6),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 3,
                ),
                decoration: BoxDecoration(
                  color: selected ? indicatorColor : Colors.transparent,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  selected ? item.selectedIcon : item.icon,
                  color: fg,
                ),
              ),
              const SizedBox(height: 2),
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    item.label,
                    maxLines: 1,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: fg,
                      fontWeight: selected
                          ? FontWeight.w600
                          : FontWeight.normal,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CenterAddButton extends StatelessWidget {
  final String tooltip;

  const _CenterAddButton({required this.tooltip});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final colors = context.appColors;

    return Semantics(
      button: true,
      label: tooltip,
      child: Tooltip(
        message: tooltip,
        child: Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: colors.brandYellow.withValues(alpha: 0.28),
          ),
          child: OpenContainer<void>(
            transitionType: ContainerTransitionType.fadeThrough,
            transitionDuration: MotionUtils.of(context, MotionUtils.emphasis),
            closedElevation: 4,
            openElevation: 0,
            closedShape: const CircleBorder(),
            closedColor: colors.brandYellow,
            openColor: scheme.surface,
            closedBuilder: (ctx, openContainer) => SizedBox(
              width: CenterFabNavBar.fabSize,
              height: CenterFabNavBar.fabSize,
              child: FloatingActionButton(
                heroTag: 'main_center_add_fab',
                elevation: 0,
                highlightElevation: 0,
                shape: const CircleBorder(),
                backgroundColor: colors.brandYellow,
                foregroundColor: colors.onBrandYellow,
                tooltip: tooltip,
                onPressed: () {
                  HapticFeedback.lightImpact();
                  openContainer();
                },
                child: const Icon(Icons.add),
              ),
            ),
            openBuilder: (ctx, _) => const AddExpenseScreen(),
          ),
        ),
      ),
    );
  }
}
