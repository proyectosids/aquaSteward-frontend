import 'package:aqua_steward/core/error/result_handler.dart';
import 'package:aqua_steward/core/extensions/l10n_extensions.dart';
import 'package:aqua_steward/core/theme/app_icon.dart';
import 'package:aqua_steward/core/theme/app_padding.dart';
import 'package:aqua_steward/core/theme/app_sizedbox.dart';
import 'package:aqua_steward/core/utils/app_validators.dart';
import 'package:aqua_steward/core/widgets/bottom_sheet_format.dart';
import 'package:aqua_steward/core/widgets/button_format.dart';
import 'package:aqua_steward/core/widgets/dropdown_format.dart';
import 'package:aqua_steward/core/widgets/text_field_format.dart';
import 'package:aqua_steward/core/widgets/text_format.dart';
import 'package:aqua_steward/features/team/presentation/providers/team_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Hoja modal inferior para invitar a un nuevo miembro al equipo del depósito.
class DialogInvite {
  static void show({required BuildContext context, required String depositId}) {
    final formKey = GlobalKey<FormState>();
    final emailController = TextEditingController();
    String selectedRole = "analyst";
    bool isLoading = false;

    BottomSheetFormat.content(
      StatefulBuilder(
        builder: (sheetCtx, setSheetState) => Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormat(
                text: sheetCtx.l10n.miembros_ingresar_correo,
                context: sheetCtx,
                type: "bodySecondary",
              ),
              AppSizedBox.height12,
              TextFieldFormat(
                labelText: sheetCtx.l10n.auth_correo,
                icon: AppIcon.emailOutlined,
                keyboardType: TextInputType.emailAddress,
                controller: emailController,
                maxLength: 40,
                validator: (val) => AppValidators.validateEmail(sheetCtx, val),
              ),
              AppSizedBox.height12,
              Padding(
                padding: AppPadding.symmetric8_0,
                child: DropdownFormat<String>(
                  value: selectedRole,
                  prefixIcon: AppIcon.personOutlined(context: sheetCtx),
                  items: [
                    DropdownMenuItem(
                      value: "analyst",
                      child: Text(sheetCtx.l10n.miembros_rol_analista),
                    ),
                    DropdownMenuItem(
                      value: "admin",
                      child: Text(sheetCtx.l10n.miembros_rol_admin),
                    ),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      setSheetState(() => selectedRole = value);
                    }
                  },
                ),
              ),
              AppSizedBox.height12,
              ButtonFormat(
                padding: EdgeInsets.zero,
                formKey: formKey,
                isLoading: isLoading,
                label: sheetCtx.l10n.comun_confirmar,
                onConfirm: () async {
                  setSheetState(() => isLoading = true);
                  final provider = context.read<TeamProvider>();
                  final result = await provider.inviteMember(
                    depositId: depositId,
                    email: emailController.text,
                    role: selectedRole,
                  );

                  if (!sheetCtx.mounted) return;
                  setSheetState(() => isLoading = false);
                  Navigator.pop(sheetCtx);
                  if (!context.mounted) return;
                  context.processResult(
                    result,
                    successMessage:
                        context.l10n.snackbar_miembro_invitado_exitoso,
                  );
                },
              ),
            ],
          ),
        ),
      ),
      title: context.l10n.miembros_agregar_titulo,
    ).show(context);
  }
}
