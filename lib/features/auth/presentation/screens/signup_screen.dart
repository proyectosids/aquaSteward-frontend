import 'package:aqua_steward/core/error/result_handler.dart';
import 'package:aqua_steward/core/extensions/l10n_extensions.dart';
import 'package:aqua_steward/core/router/app_router.dart';
import 'package:aqua_steward/core/theme/app_icon.dart';
import 'package:aqua_steward/core/theme/app_sizedbox.dart';
import 'package:aqua_steward/core/utils/app_validators.dart';
import 'package:aqua_steward/core/utils/send_otp.dart';
import 'package:aqua_steward/core/widgets/button_format.dart';
import 'package:aqua_steward/core/widgets/text_field_format.dart';
import 'package:aqua_steward/features/auth/presentation/providers/auth_provider.dart';
import 'package:aqua_steward/features/auth/presentation/widgets/auth_shell_format.dart';
import 'package:aqua_steward/features/auth/presentation/widgets/password_strength_format.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Pantalla de registro de usuario con gestión de controllers y formKey locales.
class SignupScreen extends StatefulWidget {
  final bool cardOnly;
  final void Function(Map<String, String> args)? onOtpSent;
  final VoidCallback? onBack;

  const SignupScreen({
    super.key,
    this.cardOnly = false,
    this.onOtpSent,
    this.onBack,
  });

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _passwordController.addListener(_onPasswordChanged);
  }

  void _onPasswordChanged() => setState(() {});

  @override
  void dispose() {
    _passwordController.removeListener(_onPasswordChanged);
    _nameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AuthShellFormat(
      formKey: _formKey,
      title: context.l10n.auth_registrarse,
      cardOnly: widget.cardOnly,
      onBack: widget.onBack,
      children: [
        Row(
          children: [
            Expanded(
              child: TextFieldFormat(
                labelText: context.l10n.auth_nombre,
                icon: AppIcon.personOutlined(context: context),
                keyboardType: TextInputType.name,
                controller: _nameController,
                maxLength: 20,
                validator: (val) =>
                    AppValidators.validateRequired(context, val),
              ),
            ),
            AppSizedBox.width8,
            Expanded(
              child: TextFieldFormat(
                labelText: context.l10n.auth_apellido,
                icon: AppIcon.personOutlined(context: context),
                keyboardType: TextInputType.name,
                controller: _lastNameController,
                maxLength: 20,
                validator: (val) =>
                    AppValidators.validateRequired(context, val),
              ),
            ),
          ],
        ),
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
        PasswordStrengthFormat(controller: _passwordController),
        AppSizedBox.height8,
        ButtonFormat(
          padding: EdgeInsets.zero,
          formKey: _formKey,
          label: context.l10n.auth_registrarse,
          isLoading: context.watch<AuthProvider>().isLoading,
          onConfirm: () async {
            final args = {
              "name": _nameController.text.trim(),
              "lastName": _lastNameController.text.trim(),
              "email": _emailController.text.trim(),
              "password": _passwordController.text,
            };
            if (widget.onOtpSent != null) {
              final result = await context.read<AuthProvider>().sendOtp(
                args["email"]!,
              );
              if (!context.mounted) return;
              if (context.processResult(result)) {
                widget.onOtpSent!(args);
              }
            } else {
              SendOtp(
                context: context,
                route: AppRouter.confirmation,
                arguments: args,
              ).execute();
            }
          },
        ),
      ],
    );
  }
}
