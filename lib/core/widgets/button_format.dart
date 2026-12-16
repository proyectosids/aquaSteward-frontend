import 'dart:async';
import 'dart:math' as math;
import 'package:aqua_steward/core/extensions/l10n_extensions.dart';
import 'package:aqua_steward/core/theme/app_color.dart';
import 'package:aqua_steward/core/theme/app_padding.dart';
import 'package:aqua_steward/core/theme/app_sizedbox.dart';
import 'package:aqua_steward/core/theme/app_text.dart';
import 'package:aqua_steward/core/widgets/text_format.dart';
import 'package:flutter/material.dart';

class ButtonFormat extends StatelessWidget {
  final Widget? icon;
  final String? label;
  final VoidCallback? onCancel;
  final VoidCallback? onConfirm;
  final GlobalKey<FormState>? formKey;
  final String? type;
  final bool isLoading;
  final bool isError;
  final bool isDanger;
  final EdgeInsetsGeometry? padding;
  final bool? isSelected;

  const ButtonFormat({
    super.key,
    this.icon,
    this.label,
    this.onCancel,
    this.onConfirm,
    this.formKey,
    this.type,
    this.isLoading = false,
    this.isError = false,
    this.isDanger = false,
    this.padding,
    this.isSelected,
  });

  const ButtonFormat.secondary({
    super.key,
    required this.label,
    required VoidCallback? onPressed,
    this.icon,
    this.formKey,
    this.isLoading = false,
    this.isError = false,
    this.padding,
  }) : onConfirm = onPressed,
       onCancel = null,
       type = "secondary",
       isDanger = false,
       isSelected = null;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return switch (type) {
      "secondary" => Padding(
        padding: padding ?? EdgeInsets.zero,
        child: _AnimatedFeedbackButton(
          isPrimary: false,
          icon: icon,
          label: label ?? "",
          onPressed: onConfirm,
          formKey: formKey,
          isLoading: isLoading,
          isError: isError,
        ),
      ),
      "text" => TextButton(
        onPressed: isLoading ? null : formValidate,
        style: TextButton.styleFrom(
          foregroundColor: colorScheme.onSurfaceVariant,
        ),
        child: isLoading
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (icon != null) ...[icon!, AppSizedBox.width8],
                  Text(
                    label ?? "",
                    style: AppText.button.copyWith(
                      fontWeight: FontWeight.w500,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
      ),
      "dialog" => Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: isLoading ? null : onCancel,
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(0, 44),
                padding: const EdgeInsets.symmetric(horizontal: 8),
              ),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: TextFormat(
                  text: context.l10n.comun_cancelar,
                  type: "bodySmall",
                  context: context,
                ),
              ),
            ),
          ),
          AppSizedBox.width8,
          Expanded(
            child: _AnimatedFeedbackButton(
              isPrimary: true,
              compact: true,
              isDanger: isDanger,
              label: label ?? context.l10n.comun_confirmar,
              onPressed: onConfirm,
              formKey: formKey,
              isLoading: isLoading,
              isError: isError,
            ),
          ),
        ],
      ),
      "icon" => IconButton(
        onPressed: onConfirm,
        icon: icon!,
        style: (isSelected ?? false)
            ? IconButton.styleFrom(
                backgroundColor: AppColor.primary,
                foregroundColor: AppColor.white,
              )
            : null,
      ),
      _ => Padding(
        padding: padding ?? AppPadding.symmetric16_0,
        child: _AnimatedFeedbackButton(
          isPrimary: true,
          icon: icon,
          label: label ?? "",
          onPressed: onConfirm,
          formKey: formKey,
          isLoading: isLoading,
          isError: isError,
        ),
      ),
    };
  }

  void formValidate() {
    if (formKey == null || (formKey!.currentState?.validate() ?? false)) {
      onConfirm?.call();
    }
  }
}

class _AnimatedFeedbackButton extends StatefulWidget {
  final bool isPrimary, compact, isDanger, isLoading, isError;
  final Widget? icon;
  final String label;
  final VoidCallback? onPressed;
  final GlobalKey<FormState>? formKey;

  const _AnimatedFeedbackButton({
    required this.isPrimary,
    this.compact = false,
    this.isDanger = false,
    this.icon,
    required this.label,
    required this.onPressed,
    this.formKey,
    required this.isLoading,
    required this.isError,
  });

  @override
  State<_AnimatedFeedbackButton> createState() =>
      _AnimatedFeedbackButtonState();
}

class _AnimatedFeedbackButtonState extends State<_AnimatedFeedbackButton> {
  String _feedback = 'idle';
  bool _triggered = false;
  Timer? _timer;

  @override
  void didUpdateWidget(covariant _AnimatedFeedbackButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_triggered && oldWidget.isLoading && !widget.isLoading) {
      _triggered = false;
      _timer?.cancel();
      setState(() => _feedback = widget.isError ? 'error' : 'success');
      _timer = Timer(Duration(milliseconds: widget.isError ? 380 : 750), () {
        if (mounted) setState(() => _feedback = 'idle');
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isSuccess = _feedback == 'success' && !widget.isLoading;
    final fg = (widget.isPrimary || isSuccess || widget.isDanger)
        ? AppColor.white
        : colorScheme.onSurface;

    final child = AnimatedSwitcher(
      duration: const Duration(milliseconds: 220),
      switchInCurve: Curves.easeOutBack,
      child: widget.isLoading
          ? SizedBox(
              key: const ValueKey('loading'),
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2, color: fg),
            )
          : isSuccess
          ? const Icon(
              Icons.check_rounded,
              key: ValueKey('success'),
              color: AppColor.white,
            )
          : Row(
              key: const ValueKey('idle'),
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (widget.icon != null) ...[widget.icon!, AppSizedBox.width8],
                Flexible(
                  child: Text(
                    widget.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.button.copyWith(color: fg),
                  ),
                ),
              ],
            ),
    );

    final onTap = widget.isLoading || widget.onPressed == null
        ? null
        : () {
            if (widget.formKey == null ||
                (widget.formKey!.currentState?.validate() ?? false)) {
              _triggered = true;
              widget.onPressed!();
            }
          };

    final button = widget.isPrimary
        ? ElevatedButton(
            onPressed: onTap,
            style: ElevatedButton.styleFrom(
              minimumSize: widget.compact ? const Size(0, 44) : null,
              padding: widget.compact
                  ? const EdgeInsets.symmetric(horizontal: 8)
                  : null,
              elevation: widget.compact ? 0 : null,
              backgroundColor: isSuccess
                  ? AppColor.success
                  : (widget.isDanger ? AppColor.error : null),
              foregroundColor: (isSuccess || widget.isDanger)
                  ? AppColor.white
                  : null,
            ),
            child: widget.compact
                ? FittedBox(fit: BoxFit.scaleDown, child: child)
                : child,
          )
        : OutlinedButton(
            onPressed: onTap,
            style: isSuccess
                ? OutlinedButton.styleFrom(
                    backgroundColor: AppColor.success,
                    foregroundColor: AppColor.white,
                    side: const BorderSide(color: AppColor.success),
                  )
                : null,
            child: child,
          );

    if (_feedback == 'error') {
      return TweenAnimationBuilder<double>(
        key: const ValueKey('btn_error'),
        tween: Tween(begin: 0, end: 1),
        duration: const Duration(milliseconds: 340),
        builder: (_, t, c) => Transform.translate(
          offset: Offset(math.sin(t * math.pi * 4) * 6, 0),
          child: c,
        ),
        child: button,
      );
    }
    if (isSuccess) {
      return TweenAnimationBuilder<double>(
        key: const ValueKey('btn_success'),
        tween: Tween(begin: 0.96, end: 1.0),
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeOutBack,
        builder: (_, scale, c) => Transform.scale(scale: scale, child: c),
        child: button,
      );
    }
    return button;
  }
}
