import "package:flutter/material.dart";
import "package:provider/provider.dart";
import "package:aqua_steward/core/router/imports.dart";

class AppRouter {
  // Inicio de las rutas constantes.
  static const String start = "/";
  //Auth
  static const String signup = "/signup";
  static const String signin = "/signin";
  static const String resetPassword = "/reset_password";
  static const String forgotPassword = "/forgot_password";
  static const String confirmation = "/confirmation";
  static const String deleteAccount = "/delete_account";

  // Navegación entre dashboard y perfil.
  static const String mainNavigation = "/main_navigation";

  // Gestión de usuarios
  static const String members = "/members";

  // Depósitos
  static const String depositScreen = "/deposit_screen";
  static const String detailScreen = "/detail_screen";
  static const String nearbyDevices = "/nearby_devices";

  // Alertas
  static const String alerts = "/alerts";

  // Reportes
  static const String generateReports = "/generate_reports";
  static const String pdfPreview = "/pdf_preview";

  // Soporte
  static const String support = "/support";
  static const String contact = "/contact";
  static const String userManual = "/user_manual";
  static const String about = "/about";

  //Rutas del sistema.
  static Map<String, WidgetBuilder> routes = {
    start: (context) => const AuthFlowScreen(),
    // Auth
    signup: (context) => const SignupScreen(),
    signin: (context) => const AuthFlowScreen(),
    deleteAccount: (context) => const DeleteAccountScreen(),

    forgotPassword: (context) {
      final args =
          ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
      return ForgotPassword(email: args?["email"] as String?);
    },
    resetPassword: (context) {
      final args =
          ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
      return ResetPasswordScreen(email: args?["email"] as String? ?? "");
    },
    confirmation: (context) {
      final args =
          ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
      return ConfirmationScreen(
        // Si el usuario envía contraseña va al inicio de sesión (creó cuenta).
        screen: args?["password"] != null
            ? AppRouter.signin
            : AppRouter.resetPassword,
        email: args?["email"] as String?,
        name: args?["name"] as String?,
        lastName: args?["lastName"] as String?,
        password: args?["password"] as String?,
      );
    },

    // Navegación Principal
    mainNavigation: (context) {
      final args =
          ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>?;
      return MainNavigationScreen(
        switchValues: args?["switchValues"] as Map<String, dynamic>?,
      );
    },

    // Gestión de usuarios
    members: (context) {
      final args =
          ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
      return MembersScreen(depositId: args["depositId"] as String);
    },

    // Depósitos
    depositScreen: (context) {
      final args =
          ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>?;
      return DepositScreen(deposit: args?["deposit"] as Deposit?);
    },
    detailScreen: (context) {
      final args =
          ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
      return DetailScreen(
        deposit: args["deposit"] as Deposit,
        initialParameterIndex: args["initialParameterIndex"] as int? ?? 0,
      );
    },
    nearbyDevices: (context) => const NearbyDevicesScreen(),

    // Alertas
    alerts: (context) => const NotificationScreen(),

    // Reportes
    generateReports: (context) {
      final args =
          ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>?;
      return ReportsScreen(deposit: args?["deposit"] as Deposit?);
    },
    pdfPreview: (context) {
      final args =
          ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
      return PdfScreen(dataPdf: args);
    },

    // Soporte
    support: (context) => const SupportScreen(),
    contact: (context) => ChangeNotifierProvider(
      create: (_) => ContactProvider(
        sendEmailUsecase: SendEmailUsecase(
          ContactRepositoryImpl(ContactLauncherSource()),
        ),
      ),
      child: const ContactScreen(),
    ),
    userManual: (context) => const UserManualScreen(),
    about: (context) => const AboutScreen(),
  };
}
