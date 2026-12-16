import 'package:aqua_steward/core/permissions/app_permission.dart';
import 'package:aqua_steward/core/theme/app_icon.dart';
import 'package:aqua_steward/core/theme/app_padding.dart';
import 'package:aqua_steward/core/theme/app_sizedbox.dart';
import 'package:aqua_steward/core/widgets/avatar_format.dart';
import 'package:aqua_steward/core/widgets/bottom_sheet_format.dart';
import 'package:aqua_steward/core/widgets/list_view_format.dart';
import 'package:aqua_steward/core/widgets/button_format.dart';
import 'package:aqua_steward/core/widgets/container_list_tile.dart';
import 'package:aqua_steward/core/widgets/filter_chip_format.dart';
import 'package:aqua_steward/core/widgets/menu_button_format.dart';
import 'package:aqua_steward/core/widgets/scaffold_main.dart';
import 'package:aqua_steward/core/error/result_handler.dart';
import 'package:aqua_steward/core/extensions/l10n_extensions.dart';
import 'package:aqua_steward/features/team/presentation/widgets/dialog_invite.dart';
import 'package:aqua_steward/features/auth/presentation/providers/auth_provider.dart';
import 'package:aqua_steward/features/team/domain/entities/team.dart';
import 'package:aqua_steward/features/team/presentation/providers/team_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MembersScreen extends StatefulWidget {
  final String depositId;
  final bool inSheet;

  const MembersScreen({
    super.key,
    required this.depositId,
    this.inSheet = false,
  });

  static Future<void> showSheet(
    BuildContext context, {
    required String depositId,
  }) {
    return BottomSheetFormat.content(
      MembersScreen(depositId: depositId, inSheet: true),
      title: context.l10n.comun_miembros,
    ).show(context);
  }

  @override
  State<MembersScreen> createState() => _MembersScreenState();
}

class _MembersScreenState extends State<MembersScreen> {
  int _selectedIndex = 0;

  // Rol del usuario autenticado en el depósito actual.
  String get _currentRole {
    final provider = context.read<TeamProvider>();
    final userId = context.read<AuthProvider>().currentUser?.id;
    final member = provider.members
        .where((member) => member.id == userId)
        .firstOrNull;
    return member?.role ?? "analyst";
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TeamProvider>().getMembers(
        depositId: widget.depositId,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TeamProvider>();
    final filtered = _selectedIndex == 0
        ? provider.members
              .where((m) => m.status == "accepted" || m.role == "owner")
              .toList()
        : provider.members.where((m) => m.status == "pending").toList();

    final emptyMsg = _selectedIndex == 0
        ? "No hay miembros agregados"
        : "No hay invitaciones pendientes";

    final content = [
      // Filtros y botón de agregar miembro.
      Padding(
        padding: widget.inSheet ? EdgeInsets.zero : AppPadding.symmetric16_0,
        child: Row(
          children: [
            FilterChipFormat(
              label: context.l10n.comun_miembros,
              isSelected: _selectedIndex == 0,
              onSelected: (_) => setState(() => _selectedIndex = 0),
            ),
            FilterChipFormat(
              label: context.l10n.miembros_filtro_invitaciones,
              isSelected: _selectedIndex == 1,
              onSelected: (_) => setState(() => _selectedIndex = 1),
            ),
            const Spacer(),
            if (RolePermissions.has(_currentRole, AppPermission.inviteMember))
              ButtonFormat(
                type: "icon",
                icon: AppIcon.personAdd(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
                onConfirm: () {
                  if (widget.inSheet) {
                    final parentContext = Navigator.of(context).context;
                    Navigator.pop(context);
                    DialogInvite.show(
                      context: parentContext,
                      depositId: widget.depositId,
                    );
                  } else {
                    DialogInvite.show(
                      context: context,
                      depositId: widget.depositId,
                    );
                  }
                },
              ),
          ],
        ),
      ),
      if (widget.inSheet) AppSizedBox.height12,
      ListViewFormat(
        isLoading: provider.isLoading,
        emptyMessage: emptyMsg,
        emptyWidget: AppIcon.personOff(context: context),
        itemCount: filtered.length,
        itemBuilder: (_, i) => containerMember(filtered[i]),
      ),
    ];

    if (widget.inSheet) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: content,
      );
    }

    return ScaffoldMain(
      onRefresh: () async {
        await provider.getMembers(depositId: widget.depositId);
      },
      titleAppBar: context.l10n.comun_miembros,
      children: content,
    );
  }

  // Tarjeta para cada miembro.
  Widget containerMember(Team member) {
    final name = "${member.name ?? ''} ${member.last_name ?? ''}".trim();
    final role = _labelForRole(member.role ?? "");
    final userId = context.read<AuthProvider>().currentUser?.id;

    // Los miembros sin permisos de gestión, el dueño o el usuario mismo se muestran sin menú.
    if (member.role == "owner" ||
        member.id == userId ||
        !RolePermissions.has(_currentRole, AppPermission.editMemberRole)) {
      // Avatar unificado para los miembros (sin menú).
      return ContainerListTile(
        title: name,
        subtitle: role,
        leading: AvatarFormat(name: name, size: 42),
        showTrailing: false,
      );
    }

    return MenuButtonFormat(
      items: roleMenuItems(),
      onSelected: (value) async {
        final provider = context.read<TeamProvider>();

        if (value == "delete") {
          final result = await provider.deleteMember(
            depositId: widget.depositId,
            userId: member.id!,
          );
          if (!mounted) return;
          context.processResult(
            result,
            successMessage: context.l10n.snackbar_miembro_eliminado,
          );
        } else {
          final result = await provider.updateMember(
            depositId: widget.depositId,
            userId: member.id!,
            role: value,
          );
          if (!mounted) return;
          context.processResult(result);
        }
      },
      // Avatar unificado en la tarjeta de miembro editable.
      child: ContainerListTile(
        title: name,
        subtitle: role,
        leading: AvatarFormat(name: name, size: 42),
      ),
    );
  }

  // Genera la lista de MenuItemModel para roles, con opción de incluir "eliminar".
  List<MenuItemModel> roleMenuItems({bool showDelete = true}) {
    return [
      MenuItemModel(
        value: "analyst",
        icon: AppIcon.personOutlined(context: context),
        text: context.l10n.miembros_rol_analista,
      ),
      MenuItemModel(
        value: "admin",
        icon: AppIcon.personOutlined(context: context),
        text: context.l10n.miembros_rol_admin,
      ),

      if (showDelete &&
          RolePermissions.has(_currentRole, AppPermission.deleteMember))
        MenuItemModel(
          value: "delete",
          icon: AppIcon.deleteOutline,
          text: context.l10n.comun_eliminar,
          textStyle: "bodyRed",
        ),
    ];
  }

  // Convierte el valor del rol a su etiqueta localizada.
  String _labelForRole(String role) {
    return switch (role) {
      "owner" => context.l10n.miembros_rol_propietario,
      "admin" => context.l10n.miembros_rol_admin,
      "analyst" => context.l10n.miembros_rol_analista,
      _ => role,
    };
  }
}
