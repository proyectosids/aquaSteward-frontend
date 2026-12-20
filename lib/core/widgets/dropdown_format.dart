import 'package:aqua_steward/core/theme/app_icon.dart';
import 'package:aqua_steward/core/theme/app_padding.dart';
import 'package:flutter/material.dart';

class DropdownFormat<T> extends StatelessWidget {
  final T? value;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?>? onChanged;
  final String? labelText;
  final String? hintText;
  final Widget? prefixIcon;
  final String? Function(T?)? validator;
  final bool isExpanded;
  final DropdownButtonBuilder? selectedItemBuilder;

  const DropdownFormat({
    super.key,
    required this.items,
    required this.onChanged,
    this.value,
    this.labelText,
    this.hintText,
    this.prefixIcon,
    this.validator,
    this.isExpanded = true,
    this.selectedItemBuilder,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<T>(
      dropdownColor: Theme.of(context).colorScheme.surface,
      isDense: true,
      borderRadius: BorderRadius.circular(14),
      initialValue: value,
      items: items,
      selectedItemBuilder: selectedItemBuilder,
      onChanged: onChanged,
      validator: validator,
      isExpanded: isExpanded,
      icon: AppIcon.arrowDown,
      style: Theme.of(context).textTheme.bodyLarge,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      decoration: InputDecoration(
        labelText: labelText,
        hintText: hintText,
        prefixIcon: prefixIcon != null
            ? Padding(padding: AppPadding.symmetric16_0, child: prefixIcon)
            : null,
      ),
    );
  }
}
