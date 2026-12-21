import 'dart:async';
import 'package:aqua_steward/core/network/network_validator.dart';
import 'package:aqua_steward/core/router/app_router.dart';
import 'package:aqua_steward/core/storage/session_storage.dart';
import 'package:aqua_steward/core/theme/app_color.dart';
import 'package:aqua_steward/core/theme/app_theme.dart';
import 'package:aqua_steward/core/storage/language_storage.dart';
import 'package:aqua_steward/core/storage/theme_storage.dart';
import 'package:aqua_steward/core/widgets/theme_reveal_overlay.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:aqua_steward/l10n/app_localizations.dart';
import 'package:aqua_steward/core/router/imports.dart';

// Firebase y Notificaciones
import 'package:firebase_core/firebase_core.dart';
import 'package:aqua_steward/firebase_options.dart';
import 'package:aqua_steward/core/services/notification_service.dart';

// Variables globales para almacenar la información del paquete.
late PackageInfo packageInfo;

Future<void> main() async {
  // Se inicializa Flutter antes de acceder a plugins nativos.
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(systemNavigationBarColor: Colors.transparent),
  );

  // Inicializar Firebase y el servicio de notificaciones.
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await NotificationService.instance.initialize();

  // Carga de información del sistema y preferencias guardadas.
  packageInfo = await PackageInfo.fromPlatform();
  final (theme, language) = await (
    ThemeStorage.load(),
    LanguageStorage.load(),
  ).wait;

  // Verificación de sesión previa antes de lanzar la interfaz.
  final authDataSource = AuthDataSource();
  final authRepository = AuthRepositoryImpl(authDataSource);
  final otpRemoteDataSource = OtpRemoteDataSource();
  final otpRepository = OtpRepositoryImpl(otpRemoteDataSource);

  final authProvider = AuthProvider(
    signinUseCase: SigninUseCase(authRepository),
    signupUseCase: SignupUseCase(authRepository),
    updateUserUseCase: UpdateUserUseCase(authRepository),
    resetPasswordUseCase: ResetPasswordUseCase(authRepository),
    deleteUserUseCase: DeleteUserUseCase(authRepository),
    sendOtpUseCase: SendOtpUseCase(otpRepository),
    verifyOtpUseCase: VerifyOtpUseCase(otpRepository),
  );

  final isLoggedIn = await authProvider.tryAutoLogin();
  final initialRoute = isLoggedIn ? AppRouter.mainNavigation : AppRouter.start;
  if (isLoggedIn) {
    final pending = NotificationService.instance.peekPendingTap();
    final isDepositAlert =
        pending != null &&
        pending['type'] != 'invitation' &&
        (pending['depositId']?.toString().isNotEmpty ?? false);
    if (pending != null && !isDepositAlert) {
      NotificationService.instance.consumePendingTap();
      MainNavigationScreen.selectTab(1);
    } else {
      MainNavigationScreen.selectTab(0);
    }
  }

  runApp(
    MainApp(
      savedTheme: theme,
      savedLanguage: language,
      savedAuthProvider: authProvider,
      initialRoute: initialRoute,
    ),
  );
}

// Evita la deformación elástica del contenido manteniendo un rebote suave.
class _SmoothScrollBehavior extends MaterialScrollBehavior {
  const _SmoothScrollBehavior();
  @override
  ScrollPhysics getScrollPhysics(BuildContext context) =>
      const BouncingScrollPhysics();
  @override
  Widget buildOverscrollIndicator(
    BuildContext context,
    Widget child,
    ScrollableDetails details,
  ) => child;
}

class MainApp extends StatefulWidget {
  final ThemeStorage savedTheme;
  final LanguageStorage savedLanguage;
  final AuthProvider savedAuthProvider;
  final String initialRoute;

  const MainApp({
    super.key,
    required this.savedTheme,
    required this.savedLanguage,
    required this.savedAuthProvider,
    required this.initialRoute,
  });

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  late final DepositProvider _depositProvider;
  late final ReadingProvider _readingProvider;
  late final TeamProvider _teamProvider;
  late final NotificationProvider _notificationProvider;
  VoidCallback? _authListener;
  StreamSubscription<Map<String, dynamic>>? _tapSubscription;

  @override
  void initState() {
    super.initState();

    final depositDataSource = DepositDataSourceImpl();
    final depositRepository = DepositRepositoryImpl(depositDataSource);
    _depositProvider = DepositProvider(
      getDepositsUseCase: GetDepositsUseCase(depositRepository),
      createDepositUseCase: CreateDepositUseCase(depositRepository),
      deleteDepositUseCase: DeleteDepositUseCase(depositRepository),
      updateDepositUseCase: UpdateDepositUsecase(repository: depositRepository),
      readToken: () => widget.savedAuthProvider.currentUser?.token ?? "",
    );

    final readingDataSource = ReadingDataSourceImpl();
    final readingRepository = ReadingRepositoryImpl(readingDataSource);
    final getReadingsUseCase = GetReadingsUseCase(readingRepository);
    _readingProvider = ReadingProvider(
      getReadingsUseCase: getReadingsUseCase,
      exportReadingsUseCase: ExportReadingsUseCase(readingRepository),
      getReportStatsUseCase: GetReadingReportStatsUseCase(readingRepository),
      readToken: () => widget.savedAuthProvider.currentUser?.token ?? "",
    );

    final teamDataSource = TeamDataSourceImpl();
    final teamRepository = TeamRepositoryImpl(teamDataSource);
    _teamProvider = TeamProvider(
      getMembersUseCase: GetMembersUseCase(teamRepository),
      inviteMemberUseCase: InviteMemberUseCase(teamRepository),
      deleteMemberUseCase: DeleteMemberUseCase(teamRepository),
      updateMemberUseCase: UpdateMemberUseCase(teamRepository),
      getInvitationsUseCase: GetInvitationsUseCase(teamRepository),
      acceptInvitationUseCase: AcceptInvitationUseCase(teamRepository),
      rejectInvitationUseCase: RejectInvitationUseCase(teamRepository),
      leaveDepositUseCase: LeaveDepositUseCase(teamRepository),
      readToken: () => widget.savedAuthProvider.currentUser?.token ?? "",
    );

    final notifDataSource = NotificationRemoteDataSource();
    final notifRepository = NotificationRepositoryImpl(notifDataSource);
    _notificationProvider = NotificationProvider(
      registerFCMTokenUseCase: RegisterFCMTokenUseCase(notifRepository),
      unregisterFCMTokenUseCase: UnregisterFCMTokenUseCase(notifRepository),
      getNotificationsUseCase: GetNotificationsUseCase(notifRepository),
      deleteNotificationUseCase: DeleteNotificationUseCase(notifRepository),
      deleteAllNotificationsUseCase: DeleteAllNotificationsUseCase(
        notifRepository,
      ),
      markNotificationsAsReadUseCase: MarkNotificationsAsReadUseCase(
        notifRepository,
      ),
      readToken: () => widget.savedAuthProvider.currentUser?.token ?? "",
      onMessageReceived: () {
        _depositProvider.getDeposits();
        _teamProvider.getInvitations();
      },
    );

    // Si ya existe sesión activa, inicializa el servicio de notificaciones
    if (widget.savedAuthProvider.currentUser?.token != null) {
      _notificationProvider.init();
    }

    // Sincroniza el registro de notificaciones al cambiar el estado de autenticación
    _authListener = () {
      final token = widget.savedAuthProvider.currentUser?.token;
      if (token != null && token.isNotEmpty) {
        _notificationProvider.init(token);
      }
    };
    widget.savedAuthProvider.addListener(_authListener!);

    _tapSubscription = NotificationService.instance.onNotificationTap.listen(
      (data) => unawaited(_handleNotificationNavigation(data)),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final pending = NotificationService.instance.consumePendingTap();
      if (pending != null) unawaited(_handleNotificationNavigation(pending));
    });
  }

  void _openNotificationsTab(NavigatorState navigator) {
    unawaited(_teamProvider.getInvitations());
    MainNavigationScreen.selectTab(1);
    // Se detiene en MainNavigationScreen para no regresar a la ruta raíz de login.
    navigator.popUntil(
      (route) =>
          route.settings.name == AppRouter.mainNavigation || route.isFirst,
    );
  }

  Future<void> _handleNotificationNavigation(Map<String, dynamic> data) async {
    final token = widget.savedAuthProvider.currentUser?.token;
    final navigator = SessionStorage.navigatorKey.currentState;
    if (token == null || token.isEmpty || navigator == null) return;

    if (data['type'] == 'invitation') {
      _openNotificationsTab(navigator);
      return;
    }

    final depositId = data['depositId']?.toString();
    if (depositId == null || depositId.isEmpty) {
      _openNotificationsTab(navigator);
      return;
    }

    if (_depositProvider.deposits.isEmpty) {
      await _depositProvider.getDeposits();
    }
    final match = _depositProvider.deposits.where((d) => d.id == depositId);
    if (match.isEmpty) {
      _openNotificationsTab(navigator);
      return;
    }

    const sensorIndex = {"HC-SR04": 0, "PH-4502C": 1, "TS300B": 2};
    final paramIndex = sensorIndex[data['sensorType']?.toString()] ?? 0;
    navigator.pushNamed(
      AppRouter.detailScreen,
      arguments: {"deposit": match.first, "initialParameterIndex": paramIndex},
    );
  }

  @override
  void dispose() {
    _tapSubscription?.cancel();
    if (_authListener != null) {
      widget.savedAuthProvider.removeListener(_authListener!);
    }
    _depositProvider.dispose();
    _readingProvider.dispose();
    _teamProvider.dispose();
    _notificationProvider.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: widget.savedTheme),
        ChangeNotifierProvider.value(value: widget.savedLanguage),
        ChangeNotifierProvider.value(value: widget.savedAuthProvider),
        ChangeNotifierProvider.value(value: _notificationProvider),
        ChangeNotifierProvider.value(value: _depositProvider),
        ChangeNotifierProvider.value(value: _readingProvider),
        ChangeNotifierProvider.value(value: _teamProvider),
      ],
      // Se consume el tema y el idioma para configurar la app.
      child: ThemeRevealOverlay(
        child: Consumer2<ThemeStorage, LanguageStorage>(
          builder: (context, themeStorage, languageStorage, _) => MaterialApp(
            // Permite controlar navegación desde cualquier parte sin BuildContext.
            navigatorKey: SessionStorage.navigatorKey,
            // Define el nombre de la app al abrir aplicaciones recientes.
            title: "AquaSteward",
            // Desactiva el banner de depuración.
            debugShowCheckedModeBanner: false,
            scrollBehavior: const _SmoothScrollBehavior(),
            // Temas de la app.
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            // Modo de tema actual de la app.
            themeMode: themeStorage.themeMode,

            // Se usa el idioma configurado.
            locale: languageStorage.locale,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: AppLocalizations.supportedLocales,

            initialRoute: widget.initialRoute,
            routes: AppRouter.routes,
            // Fondo ambiental global y escalado de texto seguro sin reconstruir MaterialApp.
            builder: (context, child) {
              final query = MediaQuery.of(context);
              final isDark = Theme.of(context).brightness == Brightness.dark;
              return MediaQuery(
                data: query.copyWith(
                  textScaler: query.textScaler.clamp(
                    minScaleFactor: 0.8,
                    maxScaleFactor: 1.15,
                  ),
                ),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: AppColor.backgroundGradient(context),
                  ),
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: IgnorePointer(
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: RadialGradient(
                                center: const Alignment(0.85, -0.75),
                                radius: 1.1,
                                colors: [
                                  AppColor.accent.withValues(
                                    alpha: isDark ? 0.08 : 0.04,
                                  ),
                                  Colors.transparent,
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      NetworkValidator(
                        screen: child ?? const SizedBox.shrink(),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
