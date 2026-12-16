import 'package:aqua_steward/core/extensions/l10n_extensions.dart';
import 'package:aqua_steward/core/theme/app_icon.dart';
import 'package:aqua_steward/core/theme/app_padding.dart';
import 'package:aqua_steward/core/theme/app_sizedbox.dart';
import 'package:aqua_steward/core/widgets/bottom_sheet_format.dart';
import 'package:aqua_steward/core/widgets/container_formart.dart';
import 'package:aqua_steward/core/widgets/icon_format.dart';
import 'package:aqua_steward/core/widgets/scaffold_main.dart';
import 'package:aqua_steward/core/widgets/text_format.dart';
import 'package:flutter/material.dart';

class UserManualScreen extends StatelessWidget {
  const UserManualScreen({super.key});

  static List<Widget> _buildItems(BuildContext context) {
    final sections = [
      (
        context.l10n.manual_roles_titulo,
        IconFormat(icon: AppIcon.groups2Outlined(context: context)),
        context.l10n.manual_roles_desc,
      ),
      (
        context.l10n.manual_agregar_titulo,
        const IconFormat(icon: AppIcon.waterDamageOutlined),
        context.l10n.manual_agregar_desc,
      ),
      (
        context.l10n.manual_invitaciones_titulo,
        IconFormat(icon: AppIcon.personAdd()),
        context.l10n.manual_invitaciones_desc,
      ),
      (
        context.l10n.manual_monitoreo_titulo,
        const IconFormat(icon: AppIcon.lineChart),
        context.l10n.manual_monitoreo_desc,
      ),
    ];

    return [
      for (final (title, icon, desc) in sections)
        ContainerFormat(
          children: [
            Padding(
              padding: AppPadding.all8,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      icon,
                      AppSizedBox.width8,
                      Expanded(
                        child: TextFormat(
                          text: title,
                          context: context,
                          type: "titleSmall",
                        ),
                      ),
                    ],
                  ),
                  AppSizedBox.height8,
                  TextFormat(
                    text: desc,
                    context: context,
                    type: "bodySecondary",
                  ),
                ],
              ),
            ),
          ],
        ),
    ];
  }

  static Future<void> showSheet(BuildContext context) {
    final items = _buildItems(context);
    return BottomSheetFormat(
      title: context.l10n.titulo_manual_usuario,
      children: [
        TextFormat(
          text: context.l10n.manual_guia_basica,
          context: context,
          type: "bodySecondary",
        ),
        AppSizedBox.height12,
        for (int i = 0; i < items.length; i++) ...[
          if (i > 0) AppSizedBox.height8,
          items[i],
        ],
      ],
    ).show(context);
  }

  @override
  Widget build(BuildContext context) {
    return ScaffoldMain(
      titleAppBar: context.l10n.titulo_manual_usuario,
      isResponsive: true,
      header: TextFormat(
        text: context.l10n.manual_guia_basica,
        context: context,
        type: "subtitle",
      ),
      children: _buildItems(context),
    );
  }
}
