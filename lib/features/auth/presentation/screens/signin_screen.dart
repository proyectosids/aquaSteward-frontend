import 'package:aqua_steward/core/extensions/l10n_extensions.dart';
import 'package:aqua_steward/core/router/app_router.dart';
import 'package:aqua_steward/core/theme/app_divider.dart';
import 'package:aqua_steward/core/theme/app_icon.dart';
import 'package:aqua_steward/core/utils/app_validators.dart';
import 'package:aqua_steward/core/widgets/button_format.dart';
import 'package:aqua_steward/core/error/result_handler.dart';
import 'package:aqua_steward/core/widgets/text_field_format.dart';
import 'package:aqua_steward/core/widgets/text_format.dart';
import 'package:aqua_steward/features/auth/presentation/providers/auth_provider.dart';
import 'package:aqua_steward/features/auth/presentation/widgets/auth_shell_format.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SigninScreen extends StatefulWidget {
  final bool cardOnly;
  final VoidCallback? onForgotPassword;
  final VoidCallback? onSignup;

  const SigninScreen({
    super.key,
    this.cardOnly = false,
    this.onForgotPassword,
    this.onSignup,
  });

  @override
  State<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen> {
  // Las llaves y controladores de UI pertenecen al estado efímero de la vista.
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    // Se liberan los controladores al cerrar la pantalla.
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AuthShellFormat(
      formKey: _formKey,
      title: context.l10n.auth_iniciar_sesion,
      showHeroTitle: true,
      showBackButton: false,
      cardOnly: widget.cardOnly,
      children: [
        TextFieldFormat(
          labelText: context.l10n.auth_correo,
          icon: AppIcon.emailOutlined,
          keyboardType: TextInputType.emailAddress,
          controller: _emailController,
          maxLength: 40,
          validator: (val) => AppValidators.validateEmail(context, val),
        ),
        TextFieldFormat(
          labelText: context.l10n.auth_contrasena,
          icon: AppIcon.password,
          keyboardType: TextInputType.visiblePassword,
          controller: _passwordController,
          maxLength: 30,
          validator: (val) => AppValidators.validatePassword(context, val),
        ),
        Consumer<AuthProvider>(
          builder: (context, authProvider, _) => ButtonFormat(
            padding: EdgeInsets.zero,
            formKey: _formKey,
            label: context.l10n.auth_iniciar_sesion,
            isLoading: authProvider.isLoading,
            onConfirm: () async {
              final result = await authProvider.signin(
                email: _emailController.text,
                password: _passwordController.text,
              );
              if (!context.mounted) return;
              if (context.processResult(result)) {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  AppRouter.mainNavigation,
                  (route) => false,
                );
              }
            },
          ),
        ),
        ButtonFormat(
          type: "text",
          label: context.l10n.auth_olvido_contrasena,
          onConfirm:
              widget.onForgotPassword ??
              () => Navigator.pushNamed(context, AppRouter.forgotPassword),
        ),
        AppDivider.dv8,
        Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            TextFormat(
              text: context.l10n.auth_no_tiene_cuenta,
              context: context,
              type: "body",
            ),
            ButtonFormat(
              type: "text",
              label: context.l10n.auth_registrarse,
              onConfirm:
                  widget.onSignup ??
                  () => Navigator.pushReplacementNamed(context, AppRouter.signup),
            ),
          ],
        ),
      ],
    );
  }
}
