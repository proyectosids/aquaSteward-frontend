import 'package:aqua_steward/core/extensions/l10n_extensions.dart';
import 'package:aqua_steward/core/theme/app_breakpoint.dart';
import 'package:aqua_steward/core/widgets/bottom_bar_format.dart';
import 'package:aqua_steward/core/widgets/exit_confirmation_scope.dart';
import 'package:aqua_steward/core/widgets/side_bar_format.dart';
import 'package:aqua_steward/features/auth/presentation/screens/profile_screen.dart';
import 'package:aqua_steward/features/notification/presentation/providers/notification_provider.dart';
import 'package:aqua_steward/features/notification/presentation/screens/notification_screen.dart';
import 'package:aqua_steward/features/reading/presentation/screens/dashborad_screen.dart';
import 'package:aqua_steward/features/team/presentation/providers/team_provider.dart';
import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:provider/provider.dart';

// Pantalla principal que controla la navegación responsiva.
class MainNavigationScreen extends StatefulWidget {
  final Map<String, dynamic>? switchValues;
  const MainNavigationScreen({super.key, this.switchValues});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    // Carga inicial de notificaciones e invitaciones para el contador del badge.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<NotificationProvider>().fetchNotifications();
      context.read<TeamProvider>().getInvitations();
    });
  }

  void _handleSelectTab(int index) {
    if (_currentIndex != index) {
      setState(() => _currentIndex = index);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isTablet = AppBreakpoint.isTablet(context);
    final unreadCount =
        context.watch<NotificationProvider>().unreadCount +
        context.watch<TeamProvider>().invitations.length;

    final items = [
      BottomBarItem(
        icon: const HugeIcon(icon: HugeIcons.strokeRoundedPolyTank),
        label: context.l10n.button_deposito,
      ),
      BottomBarItem(
        icon: const HugeIcon(icon: HugeIcons.strokeRoundedNotification01),
        label: context.l10n.titulo_alertas,
        badgeCount: unreadCount,
      ),
      BottomBarItem(
        icon: const HugeIcon(icon: HugeIcons.strokeRoundedUser),
        label: context.l10n.button_perfil,
      ),
    ];

    return ExitConfirmationScope(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        extendBody: true,
        body: Row(
          children: [
            if (isTablet)
              SideBarFormat(
                selectedIndex: _currentIndex,
                onPressed: _handleSelectTab,
                items: items,
              ),
            // Pestañas pre-montadas con Offstage para evitar lag en el primer toque.
            Expanded(
              key: const ValueKey("pages"),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  for (final (i, page) in [
                    (0, DashboardScreen(switchValues: widget.switchValues)),
                    (1, const NotificationScreen()),
                    (2, const ProfileScreen()),
                  ])
                    Offstage(
                      offstage: _currentIndex != i,
                      child: IgnorePointer(
                        ignoring: _currentIndex != i,
                        child: page,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
        bottomNavigationBar: isTablet
            ? null
            : BottomBarFormat(
                selectedIndex: _currentIndex,
                onPressed: _handleSelectTab,
                items: items,
              ),
      ),
    );
  }
}
