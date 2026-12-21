import 'dart:ui';
import 'package:aqua_steward/core/theme/app_color.dart';
import 'package:aqua_steward/core/widgets/badge_format.dart';
import 'package:flutter/material.dart';

// Elemento individual para la barra de navegación inferior.
class BottomBarItem {
  final Widget icon;
  final Widget? selectedIcon;
  final String label;
  final int? badgeCount;

  const BottomBarItem({
    required this.icon,
    this.selectedIcon,
    required this.label,
    this.badgeCount,
  });
}

// Barra de navegación inferior flotante tipo cápsula con píldora deslizante.
class BottomBarFormat extends StatelessWidget {
  final ValueChanged<int>? onPressed;
  final int selectedIndex;
  final List<BottomBarItem> items;

  const BottomBarFormat({
    super.key,
    this.onPressed,
    this.selectedIndex = 0,
    required this.items,
  });

  static const double _selectedWeight = 2.1;
  static const double _innerPadding = 5;
  static const Duration _animDuration = Duration(milliseconds: 280);
  static const Curve _animCurve = Curves.easeOutCubic;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const SizedBox.shrink();

    final count = items.length;
    final hasSelection = selectedIndex >= 0 && selectedIndex < count;
    final totalWeight = hasSelection ? (count - 1) + _selectedWeight : count;

    return RepaintBoundary(
      child: SafeArea(
        top: false,
        child: Container(
          margin: const EdgeInsets.only(bottom: 10, left: 16, right: 16),
          height: MediaQuery.textScalerOf(context).scale(60).clamp(60.0, 74.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            boxShadow: AppColor.glassDecoration(context).boxShadow,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: BackdropFilter(
              filter: ImageFilter.blur(
                sigmaX: AppColor.glassBlur,
                sigmaY: AppColor.glassBlur,
              ),
              child: DecoratedBox(
                decoration: AppColor.glassDecoration(
                  context,
                  borderRadius: BorderRadius.circular(999),
                ).copyWith(boxShadow: const []),
                child: LayoutBuilder(
                builder: (context, constraints) {
                  final innerWidth = constraints.maxWidth - (_innerPadding * 2);
                  final unitWidth = innerWidth / totalWeight;

                  double itemWidth(int i) =>
                      (hasSelection && i == selectedIndex)
                      ? unitWidth * _selectedWeight
                      : unitWidth;

                  double itemLeft(int targetIndex) {
                    var offset = 0.0;
                    for (var i = 0; i < targetIndex; i++) {
                      offset += itemWidth(i);
                    }
                    return offset;
                  }

                  return Stack(
                    children: [
                      AnimatedPositioned(
                        duration: _animDuration,
                        curve: _animCurve,
                        left:
                            _innerPadding +
                            (hasSelection ? itemLeft(selectedIndex) : 0),
                        top: _innerPadding,
                        bottom: _innerPadding,
                        width: hasSelection
                            ? itemWidth(selectedIndex)
                            : unitWidth,
                        child: AnimatedOpacity(
                          duration: const Duration(milliseconds: 180),
                          opacity: hasSelection ? 1 : 0,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(999),
                              color: AppColor.navActiveBg(context),
                              border: Border.all(
                                color: AppColor.navActiveBorder(context),
                              ),
                            ),
                          ),
                        ),
                      ),
                      for (var i = 0; i < count; i++)
                        AnimatedPositioned(
                          duration: _animDuration,
                          curve: _animCurve,
                          left: _innerPadding + itemLeft(i),
                          top: _innerPadding,
                          bottom: _innerPadding,
                          width: itemWidth(i),
                          child: _TabItem(
                            index: i,
                            item: items[i],
                            isSelected: hasSelection && selectedIndex == i,
                            onPressed: onPressed,
                          ),
                        ),
                    ],
                  );
                },
              ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Widget interno para cada pestaña de la cápsula.
class _TabItem extends StatelessWidget {
  final int index;
  final BottomBarItem item;
  final bool isSelected;
  final ValueChanged<int>? onPressed;

  const _TabItem({
    required this.index,
    required this.item,
    required this.isSelected,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final color = isSelected
        ? AppColor.navActiveFg(context)
        : colorScheme.onSurfaceVariant;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(999),
        onTap: () {
          if (!isSelected && onPressed != null) {
            onPressed!(index);
          }
        },
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconTheme.merge(
                  data: IconThemeData(color: color, size: 22),
                  child: BadgeFormat(
                    unreadCount: item.badgeCount ?? 0,
                    child: isSelected
                        ? (item.selectedIcon ?? item.icon)
                        : item.icon,
                  ),
                ),
                if (isSelected) ...[
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      item.label,
                      maxLines: 1,
                      softWrap: false,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        fontSize: 12,
                        color: color,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
