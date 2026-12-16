import 'dart:math' as math;
import 'package:aqua_steward/core/router/app_router.dart';
import 'package:aqua_steward/core/theme/app_padding.dart';
import 'package:aqua_steward/core/theme/app_sizedbox.dart';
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

class _ConfirmationScreenState extends State<ConfirmationScreen>
    with SingleTickerProviderStateMixin {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final List<FocusNode> _focusNodes = List.generate(4, (index) => FocusNode());
  final List<TextEditingController> _controllers = List.generate(
    4,
    (index) => TextEditingController(),
  );
  late final AnimationController _wave = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 600),
  );
  bool _isSuccess = false;

  @override
  void dispose() {
    _wave.dispose();
    for (var focusNode in _focusNodes) {
      focusNode.dispose();
    }
    for (var controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<void> _handleConfirm() async {
    final String otp = _controllers.map((c) => c.text.trim()).join();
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

    if (!context.processResult(verifyResult)) return;

    // Ola verde de éxito sobre las celdas individuales antes de avanzar.
    setState(() => _isSuccess = true);
    await _wave.forward(from: 0);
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
        Padding(
          padding: AppPadding.symmetric8_0,
          child: AnimatedBuilder(
            animation: _wave,
            builder: (context, _) => Row(
              children: [
                for (int i = 0; i < 4; i++) ...[
                  Expanded(
                    child: () {
                      final start = (i * 0.55) / 4;
                      final t = _isSuccess
                          ? Curves.easeOutCubic.transform(
                              ((_wave.value - start) / 0.45).clamp(0.0, 1.0),
                            )
                          : 0.0;
                      return Transform.translate(
                        offset: Offset(
                          0,
                          _isSuccess ? math.sin(t * math.pi) * -9.0 : 0.0,
                        ),
                        child: TextFieldFormat(
                          maxLength: 1,
                          focusNode: _focusNodes[i],
                          keyboardType: TextInputType.number,
                          isSuccess: _isSuccess && t > 0.12,
                          validator: (val) =>
                              AppValidators.validateRequired(context, val),
                          controller: _controllers[i],
                          onPaste: (text) {
                            final digits = text.replaceAll(RegExp(r'\D'), '');
                            for (int j = 0; j < 4 && j < digits.length; j++) {
                              _controllers[j].text = digits[j];
                            }
                          },
                        ),
                      );
                    }(),
                  ),
                  if (i < 3) AppSizedBox.width16,
                ],
              ],
            ),
          ),
        ),
        Consumer<AuthProvider>(
          builder: (context, authProvider, _) => ButtonFormat(
            padding: EdgeInsets.zero,
            formKey: formKey,
            label: context.l10n.comun_confirmar,
            isLoading: authProvider.isLoading,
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
