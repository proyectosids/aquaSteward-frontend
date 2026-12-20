import 'dart:math' as math;
import 'package:aqua_steward/core/theme/app_color.dart';
import 'package:aqua_steward/core/theme/app_icon.dart';
import 'package:aqua_steward/core/theme/app_padding.dart';
import 'package:aqua_steward/core/theme/app_sizedbox.dart';
import 'package:aqua_steward/core/widgets/button_format.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class TextFieldFormat extends StatefulWidget {
  final String? labelText, hintText;
  final Widget? icon, suffixIcon;
  final TextInputType? keyboardType;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final FocusNode? focusNode;
  final int maxLength;
  final int? maxLines, minLines;
  final List<TextInputFormatter>? inputFormatters;
  final ValueChanged<String>? onChanged, onPaste;
  final TextCapitalization textCapitalization;
  final bool isSuccess;
  final bool isError;
  final Duration waveDelay;

  const TextFieldFormat({
    super.key,
    this.focusNode,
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
    this.isError = false,
    this.waveDelay = Duration.zero,
  });

  // Grupo de celdas de un carácter que encapsula controladores, pegado y ola de estado.
  static Widget code({
    int length = 4,
    bool isSuccess = false,
    bool isError = false,
    required ValueChanged<String> onChanged,
    String? Function(String?)? validator,
  }) => _CodeFieldGroup(
    length: length,
    isSuccess: isSuccess,
    isError: isError,
    onChanged: onChanged,
    validator: validator,
  );

  @override
  State<TextFieldFormat> createState() => _TextFieldFormatState();
}

class _TextFieldFormatState extends State<TextFieldFormat> {
  bool? _obscureText;
  FocusNode? _internalFocusNode;

  @override
  void dispose() {
    _internalFocusNode?.dispose();
    super.dispose();
  }

  Widget _buildField(BuildContext context, bool isSingleChar, bool active) {
    final focusNode = isSingleChar
        ? (widget.focusNode ?? (_internalFocusNode ??= FocusNode()))
        : widget.focusNode;
    if (isSingleChar && focusNode != null) {
      focusNode.onKeyEvent = (_, event) {
        if (event is KeyDownEvent &&
            event.logicalKey == LogicalKeyboardKey.backspace &&
            (widget.controller?.text.isEmpty ?? true)) {
          FocusScope.of(context).previousFocus();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      };
    }

    final waveColor = widget.isError ? AppColor.error : AppColor.success;
    OutlineInputBorder? waveBorder(double width) => active
        ? OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: waveColor, width: width),
          )
        : null;
    final isPassword = widget.icon == AppIcon.password;

    return Padding(
      padding: AppPadding.symmetric8_0,
      child: TextFormField(
        focusNode: focusNode,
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
            value.isNotEmpty
                ? FocusScope.of(context).nextFocus()
                : FocusScope.of(context).previousFocus();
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
        obscureText: isPassword ? (_obscureText ?? true) : false,
        keyboardType: widget.keyboardType,
        maxLines: widget.maxLines,
        minLines: widget.minLines,
        decoration: InputDecoration(
          filled: active ? true : null,
          fillColor: active ? waveColor.withValues(alpha: 0.18) : null,
          errorStyle: isSingleChar ? const TextStyle(height: 0, fontSize: 0) : null,
          enabledBorder: waveBorder(1.6),
          focusedBorder: waveBorder(1.8),
          prefixIcon: widget.icon != null
              ? Padding(padding: AppPadding.symmetric16_0, child: widget.icon)
              : null,
          labelText: widget.labelText,
          hintText: widget.hintText,
          suffixIcon: isPassword
              ? ButtonFormat(
                  type: "icon",
                  onConfirm: () =>
                      setState(() => _obscureText = !(_obscureText ?? true)),
                  icon: (_obscureText ?? true)
                      ? AppIcon.visibility
                      : AppIcon.visibilityOff,
                )
              : widget.suffixIcon,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isSingleChar = widget.maxLength == 1 && widget.maxLines == 1;
    // La ola de estado solo aplica a celdas individuales con éxito o error activo.
    if (!isSingleChar || (!widget.isSuccess && !widget.isError)) {
      return _buildField(context, isSingleChar, false);
    }

    final totalMs = widget.waveDelay.inMilliseconds + 280;
    final delayRatio = widget.waveDelay.inMilliseconds / totalMs;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: totalMs),
      builder: (context, v, _) {
        final t = ((v - delayRatio) / (1 - delayRatio)).clamp(0.0, 1.0);
        // Al pasar la ola de error por la celda, limpia su contenido sin mover el foco.
        if (widget.isError && v >= delayRatio && (widget.controller?.text.isNotEmpty ?? false)) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted || !widget.isError) return;
            widget.controller?.clear();
            widget.onChanged?.call('');
          });
        }
        return Transform.translate(
          offset: Offset(0, math.sin(t * math.pi) * -9),
          child: _buildField(context, true, v >= delayRatio),
        );
      },
    );
  }
}

class _CodeFieldGroup extends StatefulWidget {
  final int length;
  final bool isSuccess;
  final bool isError;
  final ValueChanged<String> onChanged;
  final String? Function(String?)? validator;

  const _CodeFieldGroup({
    required this.length,
    required this.isSuccess,
    required this.isError,
    required this.onChanged,
    this.validator,
  });

  @override
  State<_CodeFieldGroup> createState() => _CodeFieldGroupState();
}

class _CodeFieldGroupState extends State<_CodeFieldGroup> {
  late final _controllers = List.generate(widget.length, (_) => TextEditingController());
  late final _focusNodes = List.generate(widget.length, (_) => FocusNode());

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  void _emit() => widget.onChanged(_controllers.map((c) => c.text.trim()).join());

  void _handlePaste(String text) {
    final digits = text.replaceAll(RegExp(r'\D'), '');
    for (var i = 0; i < widget.length && i < digits.length; i++) {
      _controllers[i].text = digits[i];
    }
    FocusScope.of(context).unfocus();
    _emit();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppPadding.symmetric8_0,
      child: Row(
        children: [
          for (var i = 0; i < widget.length; i++) ...[
            Expanded(
              child: TextFieldFormat(
                maxLength: 1,
                focusNode: _focusNodes[i],
                controller: _controllers[i],
                keyboardType: TextInputType.number,
                isSuccess: widget.isSuccess,
                isError: widget.isError,
                waveDelay: Duration(milliseconds: i * 80),
                validator: widget.validator,
                onChanged: (_) => _emit(),
                onPaste: _handlePaste,
              ),
            ),
            if (i < widget.length - 1) AppSizedBox.width16,
          ],
        ],
      ),
    );
  }
}
