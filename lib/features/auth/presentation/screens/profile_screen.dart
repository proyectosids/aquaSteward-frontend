import 'package:aqua_steward/core/error/result_handler.dart';
import 'package:aqua_steward/core/extensions/l10n_extensions.dart';
import 'package:aqua_steward/core/router/app_router.dart';
import 'package:aqua_steward/core/storage/language_storage.dart';
import 'package:aqua_steward/core/storage/theme_storage.dart';
import 'package:aqua_steward/core/theme/app_border.dart';
import 'package:aqua_steward/core/theme/app_color.dart';
import 'package:aqua_steward/core/theme/app_icon.dart';
import 'package:aqua_steward/core/theme/app_padding.dart';
import 'package:aqua_steward/core/theme/app_sizedbox.dart';
import 'package:aqua_steward/core/utils/app_validators.dart';
import 'package:aqua_steward/core/widgets/avatar_format.dart';
import 'package:aqua_steward/core/widgets/container_list_tile.dart';
import 'package:aqua_steward/core/widgets/dialog_emergent.dart';
import 'package:aqua_steward/core/widgets/icon_format.dart';
import 'package:aqua_steward/core/widgets/text_field_format.dart';
import 'package:aqua_steward/core/widgets/text_format.dart';
import 'package:aqua_steward/core/widgets/container_formart.dart';
import 'package:aqua_steward/core/widgets/filter_chip_format.dart';
import 'package:aqua_steward/core/widgets/scaffold_main.dart';
import 'package:aqua_steward/core/widgets/theme_reveal_overlay.dart';
import 'package:aqua_steward/features/auth/presentation/providers/auth_provider.dart';
import 'package:aqua_steward/features/deposit/presentation/providers/deposit_provider.dart';
import 'package:aqua_steward/features/notification/presentation/providers/notification_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with AutomaticKeepAliveClientMixin {
  // Estado local para los formularios de actualización de perfil.
  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _lastNameController;
  late String _email;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    // Inicialización de controladores con los datos actuales del usuario.
    final currentUser = context.read<AuthProvider>().currentUser;
    _nameController = TextEditingController(text: currentUser?.name);
    _lastNameController = TextEditingController(text: currentUser?.last_name);
    _email = currentUser?.email ?? "";
  }

  @override
  void dispose() {
    // Liberación de recursos al destruir el widget.
    _nameController.dispose();
    _lastNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    // Se consumen ambos proveedores para separar responsabilidades de sesión y perfil.
    final provider = context.watch<AuthProvider>();

    final themeStorage = context.watch<ThemeStorage>();
    final languageStorage = context.watch<LanguageStorage>();

    final String currentTheme = themeStorage.themeMode == ThemeMode.system
        ? "system"
        : themeStorage.themeMode == ThemeMode.light
        ? "light"
        : "dark";
    final String currentLanguage = languageStorage.locale.languageCode;

    final String name = provider.currentUser?.name ?? "";
    final String lastName = provider.currentUser?.last_name ?? "";

    return ScaffoldMain(
      children: [
        Padding(
          padding: AppPadding.symmetric8_0,
          child: Row(
            children: [
              TextFormat(
                text: context.l10n.perfil_titulo,
                context: context,
                type: "title",
              ),
            ],
          ),
        ),

        AppSizedBox.height12,

        // Encabezado de usuario; tocar el avatar o ícono de edición abre el diálogo.
        ContainerFormat(
          children: [
            Padding(
              padding: AppPadding.symmetric8_0,
              child: Center(
                child: Column(
                  children: [
                    AvatarFormat(
                      name: "$name $lastName",
                      size: 76,
                      onEditTap: () => _showEditProfileDialog(provider),
                    ),
                    AppSizedBox.height12,
                    TextFormat(
                      text: "$name $lastName",
                      context: context,
                      type: "titleSmall",
                    ),
                    AppSizedBox.height8,
                    TextFormat(
                      text: _email,
                      context: context,
                      type: "bodySecondary",
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),

        // Personalización (Tema e Idioma unificados en un solo ContainerFormat)
        TextFormat(
          text: context.l10n.perfil_personalizacion,
          context: context,
          type: "subtitle",
        ),
        ContainerFormat(
          children: [
            Padding(
              padding: AppPadding.all8,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      const IconFormat(icon: AppIcon.colorLensOutlined),
                      AppSizedBox.width8,
                      Expanded(
                        child: TextFormat(
                          text: context.l10n.perfil_tema,
                          context: context,
                          type: "body",
                        ),
                      ),
                    ],
                  ),
                  AppSizedBox.height8,
                  _ThemeSegmentedControl(
                    currentTheme: currentTheme,
                    onSelect: (themeKey, tapPosition) async {
                      if (themeKey == currentTheme) return;
                      final overlay = ThemeRevealOverlay.of(context);
                      if (overlay != null) {
                        await overlay.animateThemeChange(
                          tapPosition,
                          () => themeStorage.setTheme(themeKey),
                        );
                      } else {
                        await themeStorage.setTheme(themeKey);
                      }
                    },
                  ),
                  const Divider(height: 24),
                  Row(
                    children: [
                      const IconFormat(icon: AppIcon.languageOutlined),
                      AppSizedBox.width8,
                      Expanded(
                        child: TextFormat(
                          text: context.l10n.perfil_idioma,
                          context: context,
                          type: "body",
                        ),
                      ),
                    ],
                  ),
                  AppSizedBox.height8,
                  Row(
                    children: [
                      Expanded(
                        child: FilterChipFormat(
                          label: context.l10n.perfil_espanol,
                          isSelected: currentLanguage == 'es',
                          onSelected: (_) => languageStorage.setLanguage("es"),
                        ),
                      ),
                      AppSizedBox.width8,
                      Expanded(
                        child: FilterChipFormat(
                          label: context.l10n.perfil_ingles,
                          isSelected: currentLanguage == 'en',
                          onSelected: (_) => languageStorage.setLanguage("en"),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),

        // Configuración de cuenta (Cambiar contraseña, Cerrar sesión, Eliminar cuenta)
        TextFormat(
          text: context.l10n.perfil_ajustes_cuenta,
          context: context,
          type: "subtitle",
        ),
        ContainerListTile(
          onTap: () => Navigator.pushNamed(
            context,
            AppRouter.forgotPassword,
            arguments: {"email": _email},
          ),
          title: context.l10n.perfil_cambiar_contrasenia,
          icon: AppIcon.lockOutline,
        ),
        AppSizedBox.height12,
        ContainerListTile(
          title: context.l10n.dialogo_cerrar_sesion_titulo,
          icon: AppIcon.logoutOutlined,
          onTap: () => DialogEmergent(
            isDanger: true,
            title: context.l10n.dialogo_cerrar_sesion_titulo,
            content: TextFormat(
              text: context.l10n.dialogo_cerrar_sesion,
              context: context,
              type: "body",
            ),
            onPressed: () async {
              final token = provider.currentUser?.token;
              if (token != null) {
                await context.read<NotificationProvider>().cleanup(token);
              }
              if (context.mounted) {
                context.read<DepositProvider>().clearDeposits();
                provider.logout();
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  AppRouter.start,
                  (route) => false,
                );
              }
            },
          ).show(context),
        ),
        AppSizedBox.height12,
        ContainerListTile(
          title: context.l10n.dialogo_eliminar_cuenta_titulo,
          icon: AppIcon.noAccounts,
          onTap: () => Navigator.pushNamed(context, AppRouter.deleteAccount),
        ),

        // Soporte
        TextFormat(
          text: context.l10n.soporte_titulo,
          context: context,
          type: "subtitle",
        ),

        ContainerListTile(
          title: context.l10n.soporte_titulo,
          onTap: () => Navigator.pushNamed(context, AppRouter.support),
          icon: AppIcon.supportOutline,
        ),
        AppSizedBox.height12,
        ContainerListTile(
          title: context.l10n.soporte_acerca_de,
          icon: AppIcon.infoOutlined,
          onTap: () => Navigator.pushNamed(context, AppRouter.about),
        ),

        const SizedBox(height: 20),
      ],
    );
  }

  void _showEditProfileDialog(AuthProvider provider) {
    DialogEmergent(
      title: context.l10n.perfil_editar_titulo,
      formKey: _formkey,
      content: Form(
        key: _formkey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFieldFormat(
              labelText: context.l10n.perfil_nombre,
              icon: AppIcon.personOutlined(context: context),
              controller: _nameController,
              maxLength: 20,
              validator: (val) => AppValidators.validateRequired(context, val),
            ),
            AppSizedBox.height12,
            TextFieldFormat(
              labelText: context.l10n.perfil_apellido,
              icon: AppIcon.personOutlined(context: context),
              controller: _lastNameController,
              maxLength: 20,
              validator: (val) => AppValidators.validateRequired(context, val),
            ),
          ],
        ),
      ),
      onPressed: () {
        updateProfile(provider, context);
        Navigator.pop(context);
      },
    ).show(context);
  }

  Future<bool> updateProfile(
    AuthProvider provider,
    BuildContext context,
  ) async {
    final result = await provider.updateUser(
      name: _nameController.text,
      lastName: _lastNameController.text,
    );

    if (!mounted) return false;

    return context.processResult(
      result,
      successMessage: context.l10n.snackbar_perfil_actualizado,
    );
  }
}

/// Control segmentado en píldora para seleccionar Sistema, Claro u Oscuro.
class _ThemeSegmentedControl extends StatelessWidget {
  final String currentTheme;
  final Future<void> Function(String themeKey, Offset tapPosition) onSelect;

  const _ThemeSegmentedControl({
    required this.currentTheme,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final accentColor = AppColor.navActiveFg(context);
    final options = [
      ("system", context.l10n.perfil_tema_sistema, AppIcon.systemMode),
      ("light", context.l10n.perfil_tema_claro, AppIcon.lightMode),
      ("dark", context.l10n.perfil_tema_oscuro, AppIcon.darkMode),
    ];

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColor.tonalBg(context),
        borderRadius: AppBorder.pill,
        border: Border.all(color: AppColor.tonalBorder(context)),
      ),
      child: Row(
        children: [
          for (final (key, label, icon) in options)
            Expanded(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTapUp: (details) => onSelect(key, details.globalPosition),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOutCubic,
                  constraints: const BoxConstraints(minHeight: 44),
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
                  decoration: BoxDecoration(
                    color: currentTheme == key
                        ? AppColor.navActiveBg(context)
                        : Colors.transparent,
                    borderRadius: AppBorder.pill,
                    border: currentTheme == key
                        ? Border.all(color: AppColor.navActiveBorder(context))
                        : null,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconTheme(
                        data: IconThemeData(
                          size: 18,
                          color: currentTheme == key
                              ? accentColor
                              : colorScheme.onSurfaceVariant,
                        ),
                        child: icon,
                      ),
                      const SizedBox(width: 4),
                      Flexible(
                        child: Text(
                          label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: currentTheme == key
                                ? FontWeight.w600
                                : FontWeight.normal,
                            color: currentTheme == key
                                ? accentColor
                                : colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
