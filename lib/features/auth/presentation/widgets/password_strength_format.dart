import 'package:aqua_steward/core/extensions/l10n_extensions.dart';
import 'package:aqua_steward/core/theme/app_color.dart';
import 'package:aqua_steward/core/theme/app_sizedbox.dart';
import 'package:flutter/material.dart';

/// Barra dinámica para visualizar la fortaleza de la contraseña.
class PasswordStrengthFormat extends StatelessWidget {
  final TextEditingController? controller;
  final String? password;

  const PasswordStrengthFormat({super.key, this.controller, this.password})
    : assert(
        controller != null || password != null,
        'Debes proporcionar un controller o password.',
      );

  (double percent, Color color, String label)? _evaluate(
    BuildContext context,
    String text,
  ) {
    if (text.isEmpty) return null;
    if (text.length < 12) {
      return (0.33, AppColor.error, context.l10n.password_debil);
    }
    final hasLetters = RegExp(r'[a-zA-Z]').hasMatch(text);
    final hasNumbers = RegExp(r'\d').hasMatch(text);
    final hasSpecial = RegExp(r'[\W_]').hasMatch(text);
    if (hasLetters && hasNumbers && hasSpecial) {
      return (1.0, AppColor.success, context.l10n.password_fuerte);
    }
    return (0.66, AppColor.warning, context.l10n.password_media);
  }

  Widget _buildContent(BuildContext context, String text) {
    final strength = _evaluate(context, text);
    if (strength == null) return const SizedBox.shrink();
    final (percent, color, label) = strength;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppSizedBox.height8,
        Row(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: Container(
                  height: 6,
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withValues(alpha: 0.12),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: AnimatedFractionallySizedBox(
                      duration: const Duration(milliseconds: 250),
                      curve: Curves.easeInOut,
                      widthFactor: percent,
                      child: Container(
                        height: 6,
                        decoration: BoxDecoration(
                          color: color,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: color,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final activeController = controller;
    if (activeController != null) {
      return AnimatedBuilder(
        animation: activeController,
        builder: (context, _) => _buildContent(context, activeController.text),
      );
    }
    return _buildContent(context, password ?? '');
  }
}
