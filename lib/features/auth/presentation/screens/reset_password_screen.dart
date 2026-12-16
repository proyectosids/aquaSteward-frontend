import 'package:aqua_steward/core/error/result_handler.dart';
import 'package:aqua_steward/core/theme/app_icon.dart';
import 'package:aqua_steward/core/theme/app_sizedbox.dart';
import 'package:aqua_steward/core/utils/app_validators.dart';
import 'package:aqua_steward/core/widgets/button_format.dart';
import 'package:aqua_steward/core/widgets/text_field_format.dart';
import 'package:aqua_steward/core/extensions/l10n_extensions.dart';
import 'package:aqua_steward/core/router/app_router.dart';
import 'package:aqua_steward/features/auth/presentation/providers/auth_provider.dart';
import 'package:aqua_steward/features/auth/presentation/widgets/auth_shell_format.dart';
import 'package:aqua_steward/features/auth/presentation/widgets/password_strength_format.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ResetPasswordScreen extends StatefulWidget {
  final String email;
  final bool cardOnly;
  final VoidCallback? onSuccess;
  final VoidCallback? onBack;

  const ResetPasswordScreen({
    super.key,
    required this.email,
    this.cardOnly = false,
    this.onSuccess,
    this.onBack,
  });

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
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
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AuthShellFormat(
      formKey: _formKey,
      title: context.l10n.auth_cambiar_contrasena,
      cardOnly: widget.cardOnly,
      onBack: widget.onBack,
      children: [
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
        Consumer<AuthProvider>(
          builder: (context, authProvider, _) => ButtonFormat(
            padding: EdgeInsets.zero,
            formKey: _formKey,
            label: context.l10n.comun_confirmar,
            isLoading: authProvider.isLoading,
            onConfirm: () => resetPasswordProvider(context, authProvider),
          ),
        ),
      ],
    );
  }

  Future<void> resetPasswordProvider(
    BuildContext context,
    AuthProvider authProvider,
  ) async {
    final result = await authProvider.resetPassword(
      widget.email,
      _passwordController.text,
    );

    if (!context.mounted) return;

    final isSuccess = context.processResult(
      result,
      successMessage: context.l10n.snackbar_contrasena_restablecida,
    );
    if (isSuccess) {
      if (widget.onSuccess != null) {
        widget.onSuccess!();
      } else {
        Navigator.pushNamedAndRemoveUntil(
          context,
          AppRouter.signin,
          (route) => false,
        );
      }
    }
  }
}
