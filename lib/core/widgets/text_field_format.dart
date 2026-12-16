import 'package:aqua_steward/core/theme/app_color.dart';
import 'package:aqua_steward/core/theme/app_icon.dart';
import 'package:aqua_steward/core/theme/app_padding.dart';
import 'package:aqua_steward/core/widgets/button_format.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class TextFieldFormat extends StatefulWidget {
  final String? labelText;
  final String? hintText;
  final Widget? icon;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final FocusNode? focusNode;
  final int maxLength;
  final int? maxLines;
  final int? minLines;
  final List<TextInputFormatter>? inputFormatters;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onPaste;
  final TextCapitalization textCapitalization;
  final bool isSuccess;

  const TextFieldFormat({
    this.focusNode,
    super.key,
    this.labelText,
    this.hintText,
    this.icon,
    this.suffixIcon,
    this.keyboardType,
    this.controller,
    this.validator,
    required this.maxLength,
    this.maxLines = 1,
    this.minLines,
    this.inputFormatters,
    this.onChanged,
    this.onPaste,
    this.textCapitalization = TextCapitalization.none,
    this.isSuccess = false,
  });

  @override
  State<TextFieldFormat> createState() => _TextFieldFormatState();
}

class _TextFieldFormatState extends State<TextFieldFormat> {
  bool? _obscureText;
  FocusNode? _internalFocusNode;

  FocusNode get _focusNode =>
      widget.focusNode ?? (_internalFocusNode ??= FocusNode());

  @override
  void dispose() {
    _internalFocusNode?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isSingleChar = widget.maxLength == 1 && widget.maxLines == 1;
    if (isSingleChar) {
      _focusNode.onKeyEvent = (_, event) {
        if (event is KeyDownEvent &&
            event.logicalKey == LogicalKeyboardKey.backspace &&
            (widget.controller?.text.isEmpty ?? true)) {
          FocusScope.of(context).previousFocus();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      };
    }

    return Padding(
      padding: AppPadding.symmetric8_0,
      child: TextFormField(
        focusNode: _focusNode,
        textInputAction: widget.maxLines == 1
            ? TextInputAction.next
            : TextInputAction.newline,
        textCapitalization: widget.textCapitalization,
        onChanged: (value) {
          if (isSingleChar && widget.onPaste != null && value.length > 1) {
            widget.onPaste!(value);
            return;
          }
          if (isSingleChar) {
            if (value.isNotEmpty) {
              FocusScope.of(context).nextFocus();
            } else {
              FocusScope.of(context).previousFocus();
            }
          }
          widget.onChanged?.call(value);
        },
        inputFormatters: [
          if (!(isSingleChar && widget.onPaste != null))
            LengthLimitingTextInputFormatter(widget.maxLength),
          ...?widget.inputFormatters,
        ],
        textAlign: isSingleChar ? TextAlign.center : TextAlign.start,
        validator: widget.validator,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        style: Theme.of(context).textTheme.bodyLarge,
        cursorColor: Theme.of(context).colorScheme.onSurface,
        controller: widget.controller,
        obscureText: widget.icon == AppIcon.password
            ? _obscureText ?? true
            : false,
        keyboardType: widget.keyboardType,
        maxLines: widget.maxLines,
        minLines: widget.minLines,
        decoration: InputDecoration(
          filled: widget.isSuccess ? true : null,
          fillColor: widget.isSuccess
              ? AppColor.success.withValues(alpha: 0.18)
              : null,
          enabledBorder: widget.isSuccess
              ? OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(
                    color: AppColor.success,
                    width: 1.6,
                  ),
                )
              : null,
          focusedBorder: widget.isSuccess
              ? OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(
                    color: AppColor.success,
                    width: 1.8,
                  ),
                )
              : null,
          prefixIcon: widget.icon != null
              ? Padding(padding: AppPadding.symmetric16_0, child: widget.icon)
              : null,
          labelText: widget.labelText,
          hintText: widget.hintText,
          suffixIcon: widget.icon == AppIcon.password
              ? ButtonFormat(
                  type: "icon",
                  onConfirm: () => setState(() {
                    _obscureText = !(_obscureText ?? true);
                  }),
                  icon: (_obscureText ?? true)
                      ? AppIcon.visibility
                      : AppIcon.visibilityOff,
                )
              : widget.suffixIcon,
        ),
      ),
    );
  }
}
