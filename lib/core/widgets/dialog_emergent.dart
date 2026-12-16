import 'dart:async';
import 'dart:ui';
import 'package:aqua_steward/core/theme/app_color.dart';
import 'package:aqua_steward/core/widgets/button_format.dart';
import 'package:aqua_steward/core/widgets/text_format.dart';
import 'package:flutter/material.dart';

class DialogEmergent extends StatefulWidget {
  final String title;
  final Widget content;
  final FutureOr<void> Function() onPressed;
  final GlobalKey<FormState>? formKey;
  final bool isDanger;

  const DialogEmergent({
    super.key,
    required this.title,
    required this.content,
    required this.onPressed,
    this.formKey,
    this.isDanger = false,
  });

  // Muestra el diálogo en pantalla con barrera glassmorphism y retorna el resultado.
  Future<T?> show<T>(BuildContext context) {
    return showDialog<T>(
      context: context,
      barrierColor: AppColor.glassBarrierColor(context),
      builder: (_) => this,
    );
  }

  // Envoltorio glassmorphism reutilizable para diálogos personalizados.
  static Widget glassBox({
    required BuildContext context,
    required Widget child,
  }) {
    return Dialog(
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      shadowColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: BackdropFilter(
            filter: ImageFilter.blur(
              sigmaX: AppColor.glassBlur,
              sigmaY: AppColor.glassBlur,
            ),
            child: Container(
              padding: const EdgeInsets.fromLTRB(24, 22, 24, 16),
              decoration: AppColor.glassDecoration(context),
              child: child,
            ),
          ),
        ),
      ),
    );
  }

  @override
  State<DialogEmergent> createState() => _DialogEmergentState();
}

class _DialogEmergentState extends State<DialogEmergent> {
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !_isLoading,
      child: DialogEmergent.glassBox(
        context: context,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextFormat(
              text: widget.title,
              type: "titleSmall",
              context: context,
            ),
            const SizedBox(height: 12),
            Flexible(child: SingleChildScrollView(child: widget.content)),
            const SizedBox(height: 16),
            ButtonFormat(
              type: "dialog",
              isDanger: widget.isDanger,
              onCancel: () => Navigator.pop(context),
              onConfirm: () async {
                setState(() => _isLoading = true);
                try {
                  await widget.onPressed();
                } finally {
                  if (mounted) setState(() => _isLoading = false);
                }
              },
              formKey: widget.formKey,
              isLoading: _isLoading,
            ),
          ],
        ),
      ),
    );
  }
}
