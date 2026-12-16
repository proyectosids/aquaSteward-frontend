import 'package:aqua_steward/core/error/result_handler.dart';
import 'package:aqua_steward/core/extensions/l10n_extensions.dart';
import 'package:aqua_steward/core/router/app_router.dart';
import 'package:aqua_steward/core/theme/app_color.dart';
import 'package:aqua_steward/core/theme/app_sizedbox.dart';
import 'package:aqua_steward/core/widgets/dialog_emergent.dart';
import 'package:aqua_steward/core/widgets/text_format.dart';
import 'package:aqua_steward/features/auth/presentation/providers/auth_provider.dart';
import 'package:aqua_steward/features/auth/presentation/widgets/auth_shell_format.dart';
import 'package:aqua_steward/features/deposit/presentation/providers/deposit_provider.dart';
import 'package:aqua_steward/features/notification/presentation/providers/notification_provider.dart';
import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:provider/provider.dart';

/// Pantalla de advertencia previa dentro del marco Auth antes de confirmar la eliminación de cuenta.
class DeleteAccountScreen extends StatelessWidget {
  const DeleteAccountScreen({super.key});

  Future<void> _confirmAndDelete(BuildContext context) async {
    final authProvider = context.read<AuthProvider>();
    final email = authProvider.currentUser?.email ?? "";
    final token = authProvider.currentUser?.token;

    if (token != null) {
      await context.read<NotificationProvider>().cleanup(token);
    }

    final result = await authProvider.deleteUser(email);
    if (!context.mounted) return;

    final deleted = context.processResult(
      result,
      successMessage: context.l10n.snackbar_usuario_eliminado,
    );
    if (deleted) {
      context.read<DepositProvider>().clearDeposits();
      await authProvider.logout();
      if (!context.mounted) return;
      Navigator.pushNamedAndRemoveUntil(
        context,
        AppRouter.start,
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final losses = [
      context.l10n.eliminar_cuenta_perdida_1,
      context.l10n.eliminar_cuenta_perdida_2,
      context.l10n.eliminar_cuenta_perdida_3,
      context.l10n.eliminar_cuenta_perdida_4,
    ];

    return AuthShellFormat(
      title: context.l10n.dialogo_eliminar_cuenta_titulo,
      subtitle: context.l10n.eliminar_cuenta_subtitulo,
      children: [
        for (final item in losses) ...[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(top: 3),
                child: HugeIcon(
                  icon: HugeIcons.strokeRoundedCancelCircle,
                  color: AppColor.error,
                  size: 18,
                ),
              ),
              AppSizedBox.width8,
              Expanded(
                child: TextFormat(text: item, context: context, type: "body"),
              ),
            ],
          ),
          AppSizedBox.height8,
        ],
        AppSizedBox.height8,
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColor.error,
            foregroundColor: AppColor.white,
          ),
          icon: const HugeIcon(
            icon: HugeIcons.strokeRoundedUserBlock01,
            color: AppColor.white,
            size: 20,
          ),
          label: Text(context.l10n.dialogo_eliminar_cuenta_titulo),
          onPressed: () => DialogEmergent(
            isDanger: true,
            title: context.l10n.dialogo_eliminar_cuenta_titulo,
            content: TextFormat(
              text: context.l10n.dialogo_eliminar_cuenta,
              context: context,
              type: "body",
            ),
            onPressed: () => _confirmAndDelete(context),
          ).show(context),
        ),
      ],
    );
  }
}
