import 'package:aqua_steward/core/extensions/l10n_extensions.dart';
import 'package:aqua_steward/core/theme/app_icon.dart';
import 'package:aqua_steward/core/theme/app_sizedbox.dart';
import 'package:aqua_steward/core/widgets/button_format.dart';
import 'package:aqua_steward/core/widgets/container_formart.dart';
import 'package:aqua_steward/core/widgets/container_list_tile.dart';
import 'package:aqua_steward/core/widgets/icon_format.dart';
import 'package:aqua_steward/core/widgets/scaffold_main.dart';
import 'package:aqua_steward/core/widgets/text_format.dart';
import 'package:aqua_steward/features/support/presentation/screens/contact_screen.dart';
import 'package:aqua_steward/features/support/presentation/screens/user_manual.dart';
import 'package:aqua_steward/features/support/presentation/widgets/faq_item.dart';
import 'package:flutter/material.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final faqItems = [
      FAQItem(
        question: context.l10n.soporte_faq_p1,
        answer: context.l10n.soporte_faq_r1,
      ),
      FAQItem(
        question: context.l10n.soporte_faq_p2,
        answer: context.l10n.soporte_faq_r2,
      ),
      FAQItem(
        question: context.l10n.soporte_faq_p3,
        answer: context.l10n.soporte_faq_r3,
      ),
      FAQItem(
        question: context.l10n.soporte_faq_p4,
        answer: context.l10n.soporte_faq_r4,
      ),
      FAQItem(
        question: context.l10n.soporte_faq_p5,
        answer: context.l10n.soporte_faq_r5,
      ),
      FAQItem(
        question: context.l10n.soporte_faq_p6,
        answer: context.l10n.soporte_faq_r6,
      ),
    ];

    final contactCard = ContainerFormat(
      children: [
        const IconFormat(icon: AppIcon.contact),
        TextFormat(
          text: context.l10n.soporte_contacto_ayuda,
          context: context,
          type: "titleSmall",
        ),
        TextFormat(
          text: context.l10n.soporte_contacto_desc,
          context: context,
          type: "body",
          alignCenter: true,
        ),
        AppSizedBox.height8,
        ButtonFormat(
          padding: EdgeInsets.zero,
          label: context.l10n.soporte_contacto_boton,
          onConfirm: () => ContactScreen.showSheet(context),
        ),
      ],
    );

    return ScaffoldMain(
      titleAppBar: context.l10n.soporte_titulo,
      isResponsive: true,
      header: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ContainerListTile(
            title: context.l10n.soporte_manual,
            icon: AppIcon.manual,
            onTap: () => UserManualScreen.showSheet(context),
          ),
          AppSizedBox.height12,
          TextFormat(
            text: context.l10n.soporte_preguntas_frecuentes,
            context: context,
            type: "subtitle",
          ),
        ],
      ),
      footer: contactCard,
      children: faqItems,
    );
  }
}
