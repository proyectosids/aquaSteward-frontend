import 'package:aqua_steward/core/extensions/l10n_extensions.dart';
import 'package:aqua_steward/core/theme/app_sizedbox.dart';
import 'package:aqua_steward/core/utils/app_validators.dart';
import 'package:aqua_steward/core/widgets/bottom_sheet_format.dart';
import 'package:aqua_steward/core/widgets/button_format.dart';
import 'package:aqua_steward/core/widgets/container_formart.dart';
import 'package:aqua_steward/core/widgets/scaffold_main.dart';
import 'package:aqua_steward/core/widgets/snack_bar_format.dart';
import 'package:aqua_steward/core/widgets/text_field_format.dart';
import 'package:aqua_steward/core/widgets/text_format.dart';
import 'package:aqua_steward/features/support/data/repositories/contact_repository_impl.dart';
import 'package:aqua_steward/features/support/data/sources/contact_launcher_source.dart';
import 'package:aqua_steward/features/support/domain/usecases/send_email_usecase.dart';
import 'package:aqua_steward/features/support/presentation/providers/contact_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  static Future<void> showSheet(BuildContext context) {
    return BottomSheetFormat.content(
      ChangeNotifierProvider(
        create: (_) => ContactProvider(
          sendEmailUsecase: SendEmailUsecase(
            ContactRepositoryImpl(ContactLauncherSource()),
          ),
        ),
        child: Builder(
          builder: (ctx) {
            final provider = ctx.watch<ContactProvider>();
            return Form(
              key: provider.formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextFieldFormat(
                    controller: provider.subjectController,
                    labelText: ctx.l10n.contacto_asunto,
                    maxLength: 100,
                    validator: (val) =>
                        AppValidators.validateRequired(ctx, val),
                  ),
                  TextFieldFormat(
                    controller: provider.messageController,
                    labelText: ctx.l10n.contacto_mensaje,
                    maxLength: 1000,
                    minLines: 4,
                    maxLines: 8,
                    validator: (val) =>
                        AppValidators.validateRequired(ctx, val),
                  ),
                  AppSizedBox.height8,
                  ButtonFormat(
                    padding: EdgeInsets.zero,
                    formKey: provider.formKey,
                    label: ctx.l10n.contacto_enviar,
                    isLoading: provider.isLoading,
                    onConfirm: () => _sendEmailStatic(ctx, provider),
                  ),
                ],
              ),
            );
          },
        ),
      ),
      title: context.l10n.titulo_contactar_soporte,
    ).show(context);
  }

  static Future<void> _sendEmailStatic(
    BuildContext context,
    ContactProvider provider,
  ) async {
    try {
      await provider.sendEmail(
        subject: provider.subjectController.text,
        message: provider.messageController.text,
      );
    } catch (e) {
      if (context.mounted) {
        SnackBarFormat(
          context: context,
          message: context.l10n.snackbar_error_correo,
          isError: true,
        ).show();
      }
    }
  }

  void _sendEmail(BuildContext context, ContactProvider provider) async {
    try {
      await provider.sendEmail(
        subject: provider.subjectController.text,
        message: provider.messageController.text,
      );
    } catch (e) {
      if (context.mounted) {
        SnackBarFormat(
          context: context,
          message: context.l10n.snackbar_error_correo,
        ).show();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ContactProvider>();

    return ScaffoldMain(
      formKey: provider.formKey,
      titleAppBar: context.l10n.titulo_contactar_soporte,
      children: [
        TextFormat(
          text: context.l10n.contacto_formulario,
          context: context,
          type: "subtitle",
        ),
        ContainerFormat(
          children: [
            TextFieldFormat(
              controller: provider.subjectController,
              labelText: context.l10n.contacto_asunto,
              maxLength: 100,
              validator: (val) => AppValidators.validateRequired(context, val),
            ),
            TextFieldFormat(
              controller: provider.messageController,
              labelText: context.l10n.contacto_mensaje,
              maxLength: 1000,
              minLines: 4,
              maxLines: 8,
              validator: (val) => AppValidators.validateRequired(context, val),
            ),
            ButtonFormat(
              formKey: provider.formKey,
              label: context.l10n.contacto_enviar,
              isLoading: provider.isLoading,
              onConfirm: () => _sendEmail(context, provider),
            ),
          ],
        ),
      ],
    );
  }
}
