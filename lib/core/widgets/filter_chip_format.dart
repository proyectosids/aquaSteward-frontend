import 'package:aqua_steward/core/extensions/l10n_extensions.dart';
import 'package:aqua_steward/core/theme/app_border.dart';
import 'package:aqua_steward/core/theme/app_color.dart';
import 'package:flutter/material.dart';

class FilterChipFormat extends StatelessWidget {
  final String label;
  final bool isSelected;
  final Function(bool) onSelected;

  const FilterChipFormat({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final activeColor = colorsFilter(context);

    return Padding(
      padding: const EdgeInsets.only(right: 6),
      child: InkWell(
        borderRadius: AppBorder.pill,
        onTap: () => onSelected(!isSelected),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          constraints: const BoxConstraints(minHeight: 44),
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
          decoration: BoxDecoration(
            color: isSelected ? activeColor : AppColor.tonalBg(context),
            borderRadius: AppBorder.pill,
            border: Border.all(
              color: isSelected ? activeColor : AppColor.tonalBorder(context),
            ),
          ),
          child: Center(
            widthFactor: 1,
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 14,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                color: isSelected
                    ? (activeColor == colorScheme.onSurface
                        ? colorScheme.surface
                        : AppColor.white)
                    : colorScheme.onSurface,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Color colorsFilter(BuildContext context) {
    return label == context.l10n.sensor_nivel
        ? AppColor.parameterAqua
        : label == context.l10n.sensor_ph
        ? AppColor.parameterPH
        : label == context.l10n.sensor_turbidez
        ? AppColor.parameterTurbidity
        : Theme.of(context).colorScheme.onSurface;
  }
}
