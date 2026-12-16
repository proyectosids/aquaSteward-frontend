import 'dart:ui';
import 'package:aqua_steward/core/theme/app_color.dart';
import 'package:aqua_steward/core/widgets/badge_format.dart';
import 'package:aqua_steward/core/widgets/bottom_bar_format.dart';
import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';

// Barra lateral flotante glass colapsable para tablet y escritorio.
class SideBarFormat extends StatefulWidget {
  final int selectedIndex;
  final ValueChanged<int>? onPressed;
  final List<BottomBarItem> items;
  final Widget? header;
  final Widget? footer;
  final bool initialExpanded;

  const SideBarFormat({
    super.key,
    required this.selectedIndex,
    required this.onPressed,
    required this.items,
    this.header,
    this.footer,
    this.initialExpanded = false,
  });

  @override
  State<SideBarFormat> createState() => _SideBarFormatState();
}

class _SideBarFormatState extends State<SideBarFormat> {
  late bool _isExpanded;

  static const Duration _animDuration = Duration(milliseconds: 260);
  static const Curve _animCurve = Curves.easeOutCubic;
  static const double _step = 52.0;
  static const double _baseTop = 12.0;

  @override
  void initState() {
    super.initState();
    _isExpanded = widget.initialExpanded;
  }

  double? _activeListTop() {
    final idx = widget.selectedIndex;
    if (idx < 0 || idx >= widget.items.length) return null;
    return _baseTop + idx * _step;
  }

  @override
  Widget build(BuildContext context) {
    final activeTop = _activeListTop();

    final content = SafeArea(
      right: false,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final showLabels = constraints.maxWidth >= 145;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _SidebarHeader(
                showLabels: showLabels,
                isExpanded: _isExpanded,
                onToggle: () => setState(() => _isExpanded = !_isExpanded),
              ),
              if (widget.header != null) widget.header!,
              Expanded(
                child: SingleChildScrollView(
                  child: Stack(
                    children: [
                      AnimatedPositioned(
                        duration: _animDuration,
                        curve: _animCurve,
                        left: 10,
                        right: 10,
                        top: activeTop ?? _baseTop,
                        height: 46,
                        child: AnimatedOpacity(
                          duration: const Duration(milliseconds: 180),
                          opacity: activeTop != null ? 1 : 0,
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
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: _baseTop,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            for (var i = 0; i < widget.items.length; i++) ...[
                              _SidebarNavTile(
                                item: widget.items[i],
                                isSelected: widget.selectedIndex == i,
                                showLabel: showLabels,
                                onTap: () {
                                  if (widget.selectedIndex != i &&
                                      widget.onPressed != null) {
                                    widget.onPressed!(i);
                                  }
                                },
                              ),
                              const SizedBox(height: 6),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (widget.footer != null)
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: widget.footer!,
                ),
            ],
          );
        },
      ),
    );

    return AnimatedContainer(
      duration: _animDuration,
      curve: _animCurve,
      width: _isExpanded ? 240 : 76,
      margin: const EdgeInsets.fromLTRB(12, 12, 0, 12),
      decoration: AppColor.glassDecoration(context),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: AppColor.glassBlur,
            sigmaY: AppColor.glassBlur,
          ),
          child: content,
        ),
      ),
    );
  }
}

class _SidebarHeader extends StatelessWidget {
  final bool showLabels;
  final bool isExpanded;
  final VoidCallback onToggle;

  const _SidebarHeader({
    required this.showLabels,
    required this.isExpanded,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return SizedBox(
      height: 60,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          mainAxisAlignment: showLabels
              ? MainAxisAlignment.spaceBetween
              : MainAxisAlignment.center,
          children: [
            if (showLabels)
              Expanded(
                child: Row(
                  children: [
                    Image.asset(
                      'assets/images/logo_transparente_AquaSteward.png',
                      height: 28,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(width: 10),
                    Flexible(
                      child: Text(
                        'AquaSteward',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            IconButton(
              onPressed: onToggle,
              icon: HugeIcon(
                icon: isExpanded
                    ? HugeIcons.strokeRoundedArrowLeft01
                    : HugeIcons.strokeRoundedMenu01,
                color: isExpanded
                    ? colorScheme.onSurfaceVariant
                    : colorScheme.onSurface,
                size: 22,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SidebarNavTile extends StatelessWidget {
  final BottomBarItem item;
  final bool isSelected;
  final bool showLabel;
  final VoidCallback onTap;

  const _SidebarNavTile({
    required this.item,
    required this.isSelected,
    required this.showLabel,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final colorScheme = Theme.of(context).colorScheme;
    final contentColor = isSelected
        ? AppColor.navActiveFg(context)
        : (isDark
              ? colorScheme.onSurfaceVariant
              : AppColor.black.withValues(alpha: 0.78));

    final tile = SizedBox(
      height: 46,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(999),
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: showLabel ? 14 : 0),
            child: Row(
              mainAxisAlignment: showLabel
                  ? MainAxisAlignment.start
                  : MainAxisAlignment.center,
              children: [
                IconTheme.merge(
                  data: IconThemeData(color: contentColor, size: 22),
                  child: BadgeFormat(
                    unreadCount: item.badgeCount ?? 0,
                    child: isSelected
                        ? (item.selectedIcon ?? item.icon)
                        : item.icon,
                  ),
                ),
                if (showLabel) ...[
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      item.label,
                      maxLines: 1,
                      softWrap: false,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: contentColor,
                        fontWeight: isSelected
                            ? FontWeight.w600
                            : FontWeight.w500,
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

    return showLabel ? tile : Tooltip(message: item.label, child: tile);
  }
}
