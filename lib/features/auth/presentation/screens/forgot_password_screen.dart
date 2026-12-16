import 'package:aqua_steward/core/error/result_handler.dart';
import 'package:aqua_steward/core/router/app_router.dart';
import 'package:aqua_steward/core/theme/app_icon.dart';
import 'package:aqua_steward/core/utils/app_validators.dart';
import 'package:aqua_steward/core/utils/send_otp.dart';
import 'package:aqua_steward/core/widgets/button_format.dart';
import 'package:aqua_steward/core/widgets/text_field_format.dart';
import 'package:aqua_steward/core/extensions/l10n_extensions.dart';
import 'package:aqua_steward/features/auth/presentation/providers/auth_provider.dart';
import 'package:aqua_steward/features/auth/presentation/widgets/auth_shell_format.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Pantalla de recuperación de contraseña con gestión local de estado para UI.
class ForgotPassword extends StatefulWidget {
  final String? email;
  final bool cardOnly;
  final ValueChanged<String>? onOtpSent;
  final VoidCallback? onBack;

  const ForgotPassword({
    super.key,
    this.email,
    this.cardOnly = false,
    this.onOtpSent,
    this.onBack,
  });

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _emailController = TextEditingController(
    text: widget.email,
  );

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AuthShellFormat(
      formKey: _formKey,
      title: context.l10n.auth_olvido_contrasena,
      cardOnly: widget.cardOnly,
      onBack: widget.onBack,
      children: [
        TextFieldFormat(
          labelText: context.l10n.auth_correo,
          icon: AppIcon.emailOutlined,
          keyboardType: TextInputType.emailAddress,
          controller: _emailController,
          maxLength: 40,
          validator: (val) => AppValidators.validateEmail(context, val),
        ),
        ButtonFormat(
          padding: EdgeInsets.zero,
          formKey: _formKey,
          label: context.l10n.comun_confirmar,
          isLoading: context.watch<AuthProvider>().isLoading,
          onConfirm: () async {
            final email = _emailController.text.trim();
            if (widget.onOtpSent != null) {
              final result = await context.read<AuthProvider>().sendOtp(email);
              if (!context.mounted) return;
              if (context.processResult(result)) {
                widget.onOtpSent!(email);
              }
            } else {
              SendOtp(
                context: context,
                route: AppRouter.confirmation,
                arguments: {"email": email},
              ).execute();
            }
          },
        ),
      ],
    );
  }
}
