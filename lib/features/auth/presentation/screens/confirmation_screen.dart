import 'package:aqua_steward/core/router/app_router.dart';
import 'package:aqua_steward/core/utils/app_validators.dart';
import 'package:aqua_steward/core/widgets/button_format.dart';
import 'package:aqua_steward/core/error/result_handler.dart';
import 'package:aqua_steward/core/widgets/snack_bar_format.dart';
import 'package:aqua_steward/core/widgets/text_field_format.dart';
import 'package:aqua_steward/core/widgets/text_format.dart';
import 'package:aqua_steward/core/extensions/l10n_extensions.dart';
import 'package:aqua_steward/features/auth/presentation/providers/auth_provider.dart';
import 'package:aqua_steward/features/auth/presentation/widgets/auth_shell_format.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ConfirmationScreen extends StatefulWidget {
  final String screen;
  final String? email;
  final String? name;
  final String? lastName;
  final String? password;
  final bool cardOnly;
  final VoidCallback? onVerified;
  final VoidCallback? onBack;

  const ConfirmationScreen({
    super.key,
    required this.screen,
    this.email,
    this.name,
    this.lastName,
    this.password,
    this.cardOnly = false,
    this.onVerified,
    this.onBack,
  });

  @override
  State<ConfirmationScreen> createState() => _ConfirmationScreenState();
}

class _ConfirmationScreenState extends State<ConfirmationScreen> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  String _otp = '';
  bool _isSuccess = false;
  bool _isError = false;

  Future<void> _handleConfirm() async {
    FocusScope.of(context).unfocus();
    final String otp = _otp.trim();
    final String targetEmail = widget.email ?? "";

    if (otp.length < 4) {
      SnackBarFormat(
        context: context,
        message: "Por favor ingresa los 4 dígitos del código",
        isError: true,
      ).show();
      return;
    }

    final authProvider = context.read<AuthProvider>();

    // Verificar OTP mediante el servicio externo
    final verifyResult = await authProvider.verifyOtp(
      email: targetEmail,
      otp: otp,
    );

    if (!mounted) return;

    if (!context.processResult(verifyResult)) {
      setState(() => _isError = true);
      await Future.delayed(const Duration(milliseconds: 650));
      if (mounted) setState(() => _isError = false);
      return;
    }

    // Activa la ola verde encapsulada en cada TextFieldFormat antes de avanzar.
    setState(() => _isSuccess = true);
    await Future.delayed(const Duration(milliseconds: 600));
    if (!mounted) return;

    // Si viene del flujo de registro (name/lastName/password presentes)
    if (widget.name != null &&
        widget.password != null &&
        widget.lastName != null) {
      // Registrar usuario.
      final signupResult = await authProvider.signup(
        name: widget.name!,
        lastName: widget.lastName!,
        email: targetEmail,
        password: widget.password!,
      );

      if (!mounted) return;
      if (!context.processResult(signupResult)) return;

      final signinResult = await authProvider.signin(
        email: targetEmail,
        password: widget.password!,
      );

      if (context.processResult(
        signinResult,
        successMessage: context.l10n.snackbar_usuario_registrado,
      )) {
        Navigator.pushNamedAndRemoveUntil(
          context,
          AppRouter.mainNavigation,
          (route) => false,
        );
      }
      return;
    }

    // Flujo de restablecimiento u otro destino
    if (widget.onVerified != null) {
      widget.onVerified!();
    } else if (widget.screen == AppRouter.signin) {
      Navigator.pushNamedAndRemoveUntil(
        context,
        widget.screen,
        (route) => false,
      );
    } else {
      Navigator.pushNamed(
        context,
        widget.screen,
        arguments: {"email": targetEmail},
      );
    }
  }

  Future<void> _handleResend() async {
    final String targetEmail = widget.email ?? "";
    if (targetEmail.isEmpty) return;

    final authProvider = context.read<AuthProvider>();
    final result = await authProvider.sendOtp(targetEmail);

    if (!mounted) return;

    context.processResult(
      result,
      successMessage: "Código de verificación reenviado a $targetEmail",
    );
  }

  @override
  Widget build(BuildContext context) {
    return AuthShellFormat(
      formKey: formKey,
      title: context.l10n.auth_confirmar_codigo,
      subtitle: "${context.l10n.auth_ingresa_codigo}\n${widget.email ?? ''}",
      cardOnly: widget.cardOnly,
      onBack: widget.onBack,
      children: [
        TextFieldFormat.code(
          isSuccess: _isSuccess,
          isError: _isError,
          onChanged: (code) => _otp = code,
          validator: (val) => AppValidators.validateRequired(context, val),
        ),
        Consumer<AuthProvider>(
          builder: (context, authProvider, _) => ButtonFormat(
            padding: EdgeInsets.zero,
            formKey: formKey,
            label: context.l10n.comun_confirmar,
            isLoading: authProvider.isLoading,
            isError: authProvider.hasError || _isError,
            onConfirm: _handleConfirm,
          ),
        ),
        Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            TextFormat(
              text: context.l10n.auth_no_recibiste,
              context: context,
              type: "body",
            ),
            ButtonFormat(
              type: "text",
              label: context.l10n.auth_reenviar,
              onConfirm: _handleResend,
            ),
          ],
        ),
      ],
    );
  }
}
