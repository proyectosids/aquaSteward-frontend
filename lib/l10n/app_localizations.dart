import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
  ];

  /// No description provided for @comun_guardar.
  ///
  /// In es, this message translates to:
  /// **'Guardar'**
  String get comun_guardar;

  /// No description provided for @comun_cancelar.
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get comun_cancelar;

  /// No description provided for @comun_eliminar.
  ///
  /// In es, this message translates to:
  /// **'Eliminar'**
  String get comun_eliminar;

  /// No description provided for @comun_confirmar.
  ///
  /// In es, this message translates to:
  /// **'Confirmar'**
  String get comun_confirmar;

  /// No description provided for @comun_error.
  ///
  /// In es, this message translates to:
  /// **'Ha ocurrido un error: {message}'**
  String comun_error(Object message);

  /// No description provided for @comun_cargando.
  ///
  /// In es, this message translates to:
  /// **'Cargando...'**
  String get comun_cargando;

  /// No description provided for @comun_miembros.
  ///
  /// In es, this message translates to:
  /// **'Miembros'**
  String get comun_miembros;

  /// No description provided for @comun_deposito.
  ///
  /// In es, this message translates to:
  /// **'Depósito'**
  String get comun_deposito;

  /// No description provided for @comun_umbrales.
  ///
  /// In es, this message translates to:
  /// **'Umbrales'**
  String get comun_umbrales;

  /// No description provided for @comun_abandonar.
  ///
  /// In es, this message translates to:
  /// **'Abandonar'**
  String get comun_abandonar;

  /// No description provided for @comun_rango.
  ///
  /// In es, this message translates to:
  /// **'Rango: {min} - {max} {unit}'**
  String comun_rango(Object max, Object min, Object unit);

  /// No description provided for @comun_horas.
  ///
  /// In es, this message translates to:
  /// **'Horas'**
  String get comun_horas;

  /// No description provided for @comun_dias.
  ///
  /// In es, this message translates to:
  /// **'Días'**
  String get comun_dias;

  /// No description provided for @logo_nombre.
  ///
  /// In es, this message translates to:
  /// **'AquaSteward'**
  String get logo_nombre;

  /// No description provided for @logo_slogan.
  ///
  /// In es, this message translates to:
  /// **'Monitoreo Inteligente del Agua'**
  String get logo_slogan;

  /// No description provided for @button_deposito.
  ///
  /// In es, this message translates to:
  /// **'Depósitos'**
  String get button_deposito;

  /// No description provided for @button_perfil.
  ///
  /// In es, this message translates to:
  /// **'Perfil'**
  String get button_perfil;

  /// No description provided for @red_sin_conexion.
  ///
  /// In es, this message translates to:
  /// **'Sin conexión a internet'**
  String get red_sin_conexion;

  /// No description provided for @red_conexion_restaurada.
  ///
  /// In es, this message translates to:
  /// **'Conexión a internet restaurada'**
  String get red_conexion_restaurada;

  /// No description provided for @dialogo_salida.
  ///
  /// In es, this message translates to:
  /// **'¿Estás seguro que deseas salir de este espacio?'**
  String get dialogo_salida;

  /// No description provided for @dialogo_salida_titulo.
  ///
  /// In es, this message translates to:
  /// **'Salir de AquaSteward'**
  String get dialogo_salida_titulo;

  /// No description provided for @dialogo_eliminar_deposito.
  ///
  /// In es, this message translates to:
  /// **'¿Estás seguro que deseas eliminar este depósito?'**
  String get dialogo_eliminar_deposito;

  /// No description provided for @dialogo_eliminar_deposito_titulo.
  ///
  /// In es, this message translates to:
  /// **'Eliminar depósito'**
  String get dialogo_eliminar_deposito_titulo;

  /// No description provided for @dialogo_abandonar_equipo.
  ///
  /// In es, this message translates to:
  /// **'¿Estás seguro que deseas abandonar este equipo?'**
  String get dialogo_abandonar_equipo;

  /// No description provided for @dialogo_abandonar_equipo_titulo.
  ///
  /// In es, this message translates to:
  /// **'Abandonar equipo'**
  String get dialogo_abandonar_equipo_titulo;

  /// No description provided for @dialogo_eliminar_cuenta.
  ///
  /// In es, this message translates to:
  /// **'¿Estás seguro que deseas eliminar tu cuenta?'**
  String get dialogo_eliminar_cuenta;

  /// No description provided for @dialogo_eliminar_cuenta_titulo.
  ///
  /// In es, this message translates to:
  /// **'Eliminar cuenta'**
  String get dialogo_eliminar_cuenta_titulo;

  /// No description provided for @dialogo_cerrar_sesion.
  ///
  /// In es, this message translates to:
  /// **'¿Estás seguro que deseas cerrar sesión?'**
  String get dialogo_cerrar_sesion;

  /// No description provided for @dialogo_cerrar_sesion_titulo.
  ///
  /// In es, this message translates to:
  /// **'Cerrar sesión'**
  String get dialogo_cerrar_sesion_titulo;

  /// No description provided for @dialogo_eliminar_alertas.
  ///
  /// In es, this message translates to:
  /// **'¿Estás seguro que deseas eliminar todas las alertas?'**
  String get dialogo_eliminar_alertas;

  /// No description provided for @dialogo_eliminar_alertas_titulo.
  ///
  /// In es, this message translates to:
  /// **'Eliminar alertas'**
  String get dialogo_eliminar_alertas_titulo;

  /// No description provided for @dialogo_presiona_nuevamente_salir.
  ///
  /// In es, this message translates to:
  /// **'Desliza de nuevo para salir'**
  String get dialogo_presiona_nuevamente_salir;

  /// No description provided for @titulo_dashboard.
  ///
  /// In es, this message translates to:
  /// **'Depósitos'**
  String get titulo_dashboard;

  /// No description provided for @titulo_soporte.
  ///
  /// In es, this message translates to:
  /// **'Soporte'**
  String get titulo_soporte;

  /// No description provided for @titulo_acerca_de.
  ///
  /// In es, this message translates to:
  /// **'Acerca de'**
  String get titulo_acerca_de;

  /// No description provided for @titulo_perfil.
  ///
  /// In es, this message translates to:
  /// **'Perfil'**
  String get titulo_perfil;

  /// No description provided for @titulo_manual_usuario.
  ///
  /// In es, this message translates to:
  /// **'Manual de usuario'**
  String get titulo_manual_usuario;

  /// No description provided for @titulo_contactar_soporte.
  ///
  /// In es, this message translates to:
  /// **'Contactar Soporte'**
  String get titulo_contactar_soporte;

  /// No description provided for @titulo_reportes.
  ///
  /// In es, this message translates to:
  /// **'Reportes'**
  String get titulo_reportes;

  /// No description provided for @titulo_alertas.
  ///
  /// In es, this message translates to:
  /// **'Notificaciones'**
  String get titulo_alertas;

  /// No description provided for @titulo_detalles_sensor.
  ///
  /// In es, this message translates to:
  /// **'Detalles de {sensorName}'**
  String titulo_detalles_sensor(Object sensorName);

  /// No description provided for @titulo_vista_previa_pdf.
  ///
  /// In es, this message translates to:
  /// **'Vista Previa de Reporte'**
  String get titulo_vista_previa_pdf;

  /// No description provided for @titulo_reporte_pdf.
  ///
  /// In es, this message translates to:
  /// **'Reporte de AquaSteward'**
  String get titulo_reporte_pdf;

  /// No description provided for @titulo_dispositivos_cercanos.
  ///
  /// In es, this message translates to:
  /// **'Dispositivos Cercanos'**
  String get titulo_dispositivos_cercanos;

  /// No description provided for @dispositivos_buscando.
  ///
  /// In es, this message translates to:
  /// **'Buscando dispositivos en tu red...'**
  String get dispositivos_buscando;

  /// No description provided for @dispositivos_no_encontrados.
  ///
  /// In es, this message translates to:
  /// **'No se encontraron kits en esta red'**
  String get dispositivos_no_encontrados;

  /// No description provided for @dispositivos_reintentar.
  ///
  /// In es, this message translates to:
  /// **'Volver a buscar'**
  String get dispositivos_reintentar;

  /// No description provided for @dispositivos_ayuda_red.
  ///
  /// In es, this message translates to:
  /// **'Asegúrate de que tu teléfono y el kit estén en la misma red Wi-Fi (2.4 GHz).'**
  String get dispositivos_ayuda_red;

  /// No description provided for @dispositivos_conectar.
  ///
  /// In es, this message translates to:
  /// **'Seleccionar'**
  String get dispositivos_conectar;

  /// No description provided for @auth_iniciar_sesion.
  ///
  /// In es, this message translates to:
  /// **'Iniciar sesión'**
  String get auth_iniciar_sesion;

  /// No description provided for @auth_registrarse.
  ///
  /// In es, this message translates to:
  /// **'Registrarse'**
  String get auth_registrarse;

  /// No description provided for @auth_correo.
  ///
  /// In es, this message translates to:
  /// **'Correo electrónico'**
  String get auth_correo;

  /// No description provided for @auth_contrasena.
  ///
  /// In es, this message translates to:
  /// **'Contraseña'**
  String get auth_contrasena;

  /// No description provided for @auth_nombre.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get auth_nombre;

  /// No description provided for @auth_apellido.
  ///
  /// In es, this message translates to:
  /// **'Apellido'**
  String get auth_apellido;

  /// No description provided for @auth_olvido_contrasena.
  ///
  /// In es, this message translates to:
  /// **'¿Olvidaste tu contraseña?'**
  String get auth_olvido_contrasena;

  /// No description provided for @auth_no_tiene_cuenta.
  ///
  /// In es, this message translates to:
  /// **'¿No tienes cuenta?'**
  String get auth_no_tiene_cuenta;

  /// No description provided for @auth_tiene_cuenta.
  ///
  /// In es, this message translates to:
  /// **'¿Tienes cuenta?'**
  String get auth_tiene_cuenta;

  /// No description provided for @auth_confirmar_codigo.
  ///
  /// In es, this message translates to:
  /// **'Confirmar código'**
  String get auth_confirmar_codigo;

  /// No description provided for @auth_ingresa_codigo.
  ///
  /// In es, this message translates to:
  /// **'Ingresa el código de 4 dígitos enviado a tu correo (revisa también spam).'**
  String get auth_ingresa_codigo;

  /// No description provided for @auth_no_recibiste.
  ///
  /// In es, this message translates to:
  /// **'¿No lo recibiste?'**
  String get auth_no_recibiste;

  /// No description provided for @auth_reenviar.
  ///
  /// In es, this message translates to:
  /// **'Reenviar'**
  String get auth_reenviar;

  /// No description provided for @auth_cambiar_contrasena.
  ///
  /// In es, this message translates to:
  /// **'Cambiar contraseña'**
  String get auth_cambiar_contrasena;

  /// No description provided for @perfil_titulo.
  ///
  /// In es, this message translates to:
  /// **'Perfil'**
  String get perfil_titulo;

  /// No description provided for @perfil_nombre.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get perfil_nombre;

  /// No description provided for @perfil_apellido.
  ///
  /// In es, this message translates to:
  /// **'Apellido'**
  String get perfil_apellido;

  /// No description provided for @perfil_ajustes_cuenta.
  ///
  /// In es, this message translates to:
  /// **'Configuración de Cuenta'**
  String get perfil_ajustes_cuenta;

  /// No description provided for @perfil_personalizacion.
  ///
  /// In es, this message translates to:
  /// **'Personalización'**
  String get perfil_personalizacion;

  /// No description provided for @perfil_tema_idioma.
  ///
  /// In es, this message translates to:
  /// **'Tema e Idioma'**
  String get perfil_tema_idioma;

  /// No description provided for @perfil_cambiar_contrasenia.
  ///
  /// In es, this message translates to:
  /// **'Cambiar contraseña'**
  String get perfil_cambiar_contrasenia;

  /// No description provided for @perfil_cambiar_dialogo_titulo.
  ///
  /// In es, this message translates to:
  /// **'Cambiar {field}'**
  String perfil_cambiar_dialogo_titulo(Object field);

  /// No description provided for @perfil_editar_titulo.
  ///
  /// In es, this message translates to:
  /// **'Editar perfil'**
  String get perfil_editar_titulo;

  /// No description provided for @perfil_tema.
  ///
  /// In es, this message translates to:
  /// **'Tema'**
  String get perfil_tema;

  /// No description provided for @perfil_tema_sistema.
  ///
  /// In es, this message translates to:
  /// **'Sistema'**
  String get perfil_tema_sistema;

  /// No description provided for @perfil_tema_claro.
  ///
  /// In es, this message translates to:
  /// **'Claro'**
  String get perfil_tema_claro;

  /// No description provided for @perfil_tema_oscuro.
  ///
  /// In es, this message translates to:
  /// **'Oscuro'**
  String get perfil_tema_oscuro;

  /// No description provided for @perfil_idioma.
  ///
  /// In es, this message translates to:
  /// **'Idioma'**
  String get perfil_idioma;

  /// No description provided for @perfil_espanol.
  ///
  /// In es, this message translates to:
  /// **'Español'**
  String get perfil_espanol;

  /// No description provided for @perfil_ingles.
  ///
  /// In es, this message translates to:
  /// **'Inglés'**
  String get perfil_ingles;

  /// No description provided for @dashboard_titulo.
  ///
  /// In es, this message translates to:
  /// **'Mis Depósitos'**
  String get dashboard_titulo;

  /// No description provided for @dashboard_estado.
  ///
  /// In es, this message translates to:
  /// **'Estado:'**
  String get dashboard_estado;

  /// No description provided for @dashboard_sin_depositos.
  ///
  /// In es, this message translates to:
  /// **'No hay depósitos agregados'**
  String get dashboard_sin_depositos;

  /// No description provided for @dashboard_agregar_deposito.
  ///
  /// In es, this message translates to:
  /// **'Agregar depósito'**
  String get dashboard_agregar_deposito;

  /// No description provided for @dashboard_nota_tarjetas.
  ///
  /// In es, this message translates to:
  /// **'Toca una tarjeta para consultar sus detalles'**
  String get dashboard_nota_tarjetas;

  /// No description provided for @sensor_nivel.
  ///
  /// In es, this message translates to:
  /// **'Nivel'**
  String get sensor_nivel;

  /// No description provided for @sensor_ph.
  ///
  /// In es, this message translates to:
  /// **'pH'**
  String get sensor_ph;

  /// No description provided for @sensor_turbidez.
  ///
  /// In es, this message translates to:
  /// **'Turbidez'**
  String get sensor_turbidez;

  /// No description provided for @sensor_valor_pantalla.
  ///
  /// In es, this message translates to:
  /// **'El valor de {sensorName} es {value}'**
  String sensor_valor_pantalla(Object sensorName, Object value);

  /// No description provided for @soporte_titulo.
  ///
  /// In es, this message translates to:
  /// **'Soporte'**
  String get soporte_titulo;

  /// No description provided for @soporte_manual.
  ///
  /// In es, this message translates to:
  /// **'Manual de usuario'**
  String get soporte_manual;

  /// No description provided for @soporte_acerca_de.
  ///
  /// In es, this message translates to:
  /// **'Acerca de'**
  String get soporte_acerca_de;

  /// No description provided for @soporte_preguntas_frecuentes.
  ///
  /// In es, this message translates to:
  /// **'Preguntas Frecuentes'**
  String get soporte_preguntas_frecuentes;

  /// No description provided for @soporte_faq_p1.
  ///
  /// In es, this message translates to:
  /// **'1. ¿Qué significa la turbidez del agua?'**
  String get soporte_faq_p1;

  /// No description provided for @soporte_faq_r1.
  ///
  /// In es, this message translates to:
  /// **'La turbidez indica la cantidad de partículas presentes en el agua. Un valor alto puede afectar la calidad.'**
  String get soporte_faq_r1;

  /// No description provided for @soporte_faq_p2.
  ///
  /// In es, this message translates to:
  /// **'2. ¿Qué significa el pH del agua?'**
  String get soporte_faq_p2;

  /// No description provided for @soporte_faq_r2.
  ///
  /// In es, this message translates to:
  /// **'El pH indica la acidez o alcalinidad del agua. Un valor alto puede afectar la calidad.'**
  String get soporte_faq_r2;

  /// No description provided for @soporte_faq_p3.
  ///
  /// In es, this message translates to:
  /// **'3. ¿Por qué recibo notificaciones de nivel de agua?'**
  String get soporte_faq_p3;

  /// No description provided for @soporte_faq_r3.
  ///
  /// In es, this message translates to:
  /// **'Se envían alertas cuando el nivel se acerca al límite establecido en la configuración.'**
  String get soporte_faq_r3;

  /// No description provided for @soporte_faq_p4.
  ///
  /// In es, this message translates to:
  /// **'4. ¿Cómo asigno límites y umbrales?'**
  String get soporte_faq_p4;

  /// No description provided for @soporte_faq_r4.
  ///
  /// In es, this message translates to:
  /// **'Asignando límites y umbrales al momento de crear o modificar un depósito.'**
  String get soporte_faq_r4;

  /// No description provided for @soporte_faq_p5.
  ///
  /// In es, this message translates to:
  /// **'5. ¿Qué hago si no recibo notificaciones?'**
  String get soporte_faq_p5;

  /// No description provided for @soporte_faq_r5.
  ///
  /// In es, this message translates to:
  /// **'Verifica tu conexión y que las notificaciones estén activadas tanto en la app como en el sistema operativo.'**
  String get soporte_faq_r5;

  /// No description provided for @soporte_faq_p6.
  ///
  /// In es, this message translates to:
  /// **'6. ¿Con qué frecuencia se actualizan las lecturas?'**
  String get soporte_faq_p6;

  /// No description provided for @soporte_faq_r6.
  ///
  /// In es, this message translates to:
  /// **'Los sensores envían datos en tiempo real, con un tiempo de actualización de 5 segundos.'**
  String get soporte_faq_r6;

  /// No description provided for @soporte_contacto_ayuda.
  ///
  /// In es, this message translates to:
  /// **'¿Necesitas más ayuda?'**
  String get soporte_contacto_ayuda;

  /// No description provided for @soporte_contacto_desc.
  ///
  /// In es, this message translates to:
  /// **'Si no encontraste lo que buscabas, nuestro equipo de soporte técnico está listo para ayudarte.'**
  String get soporte_contacto_desc;

  /// No description provided for @soporte_contacto_boton.
  ///
  /// In es, this message translates to:
  /// **'Contactar Soporte'**
  String get soporte_contacto_boton;

  /// No description provided for @manual_guia_basica.
  ///
  /// In es, this message translates to:
  /// **'Guía básica'**
  String get manual_guia_basica;

  /// No description provided for @manual_roles_titulo.
  ///
  /// In es, this message translates to:
  /// **'1. Roles y Permisos del Depósito'**
  String get manual_roles_titulo;

  /// No description provided for @manual_roles_desc.
  ///
  /// In es, this message translates to:
  /// **'AquaSteward organiza la colaboración según 3 roles jerárquicos:\n• Analista: Monitoreo activo. Puede visualizar lecturas, registros y alertas, consultar miembros del equipo, generar reportes y exportar registros.\n• Administrador: Incluye los permisos de Analista, más la capacidad de editar la configuración del depósito, gestionar miembros (invitar y eliminar usuarios) y administrar notificaciones.\n• Propietario: Incluye todos los permisos anteriores y es el único con facultad para eliminar el depósito.'**
  String get manual_roles_desc;

  /// No description provided for @manual_agregar_titulo.
  ///
  /// In es, this message translates to:
  /// **'2. Cómo agregar un nuevo Depósito'**
  String get manual_agregar_titulo;

  /// No description provided for @manual_agregar_desc.
  ///
  /// In es, this message translates to:
  /// **'Cualquier usuario puede registrar un nuevo depósito de agua:\n1. Ve a la sección Depósitos y presiona el botón de agregar (+).\n2. Datos Generales: Ingresa el nombre y la ubicación del depósito.\n3. Sensores: Configura los sensores instalados (Nivel, pH, Turbidez).\n4. Rangos de Alerta: Establece los límites mínimos y máximos para recibir alertas cuando los valores salgan de los parámetros de seguridad.'**
  String get manual_agregar_desc;

  /// No description provided for @manual_invitaciones_titulo.
  ///
  /// In es, this message translates to:
  /// **'3. Gestión de Miembros e Invitaciones'**
  String get manual_invitaciones_titulo;

  /// No description provided for @manual_invitaciones_desc.
  ///
  /// In es, this message translates to:
  /// **'Para colaborar en la supervisión de depósitos:\n• Enviar Invitación: El Propietario o Administrador ingresa el correo del usuario y le asigna un rol (Administrador o Analista).\n• Responder Invitación: El usuario invitado recibe la notificación en la app donde puede aceptar o rechazar la solicitud.\n• Gestión de Equipo: Administradores y Propietarios pueden modificar roles o eliminar miembros desde la sección de Miembros.'**
  String get manual_invitaciones_desc;

  /// No description provided for @manual_monitoreo_titulo.
  ///
  /// In es, this message translates to:
  /// **'4. Monitoreo, Alertas y Reportes'**
  String get manual_monitoreo_titulo;

  /// No description provided for @manual_monitoreo_desc.
  ///
  /// In es, this message translates to:
  /// **'Supervisión integral de la calidad del agua:\n• Lecturas y Registros: Consulta el estado en tiempo real y el historial de nivel, pH y turbidez.\n• Alertas: Recibe y gestiona notificaciones cuando una medida exceda los rangos configurados.\n• Reportes: Genera reportes de estado y exporta registros para análisis o auditoría.'**
  String get manual_monitoreo_desc;

  /// No description provided for @contacto_titulo.
  ///
  /// In es, this message translates to:
  /// **'Contacto'**
  String get contacto_titulo;

  /// No description provided for @contacto_formulario.
  ///
  /// In es, this message translates to:
  /// **'Formulario de Contacto'**
  String get contacto_formulario;

  /// No description provided for @contacto_asunto.
  ///
  /// In es, this message translates to:
  /// **'Asunto'**
  String get contacto_asunto;

  /// No description provided for @contacto_mensaje.
  ///
  /// In es, this message translates to:
  /// **'Mensaje'**
  String get contacto_mensaje;

  /// No description provided for @contacto_enviar.
  ///
  /// In es, this message translates to:
  /// **'Enviar Mensaje'**
  String get contacto_enviar;

  /// No description provided for @reporte_periodo.
  ///
  /// In es, this message translates to:
  /// **'Periodo del reporte'**
  String get reporte_periodo;

  /// No description provided for @reporte_filtro_dia.
  ///
  /// In es, this message translates to:
  /// **'Día'**
  String get reporte_filtro_dia;

  /// No description provided for @reporte_filtro_semana.
  ///
  /// In es, this message translates to:
  /// **'Semana'**
  String get reporte_filtro_semana;

  /// No description provided for @reporte_filtro_mes.
  ///
  /// In es, this message translates to:
  /// **'Mes'**
  String get reporte_filtro_mes;

  /// No description provided for @reporte_seleccionar_fecha.
  ///
  /// In es, this message translates to:
  /// **'Seleccionar fecha'**
  String get reporte_seleccionar_fecha;

  /// No description provided for @reporte_abrir_calendario.
  ///
  /// In es, this message translates to:
  /// **'Toque para abrir calendario'**
  String get reporte_abrir_calendario;

  /// No description provided for @reporte_metricas.
  ///
  /// In es, this message translates to:
  /// **'Métricas y Visualización'**
  String get reporte_metricas;

  /// No description provided for @reporte_estadisticas.
  ///
  /// In es, this message translates to:
  /// **'Estadísticas promedio'**
  String get reporte_estadisticas;

  /// No description provided for @reporte_tendencias.
  ///
  /// In es, this message translates to:
  /// **'Visualización de tendencias'**
  String get reporte_tendencias;

  /// No description provided for @reporte_cumplimiento.
  ///
  /// In es, this message translates to:
  /// **'Porcentaje de Cumplimiento'**
  String get reporte_cumplimiento;

  /// No description provided for @reporte_grafico_cumplimiento.
  ///
  /// In es, this message translates to:
  /// **'Gráfico de barras de progreso'**
  String get reporte_grafico_cumplimiento;

  /// No description provided for @reporte_estabilidad.
  ///
  /// In es, this message translates to:
  /// **'Estabilidad'**
  String get reporte_estabilidad;

  /// No description provided for @reporte_grafico_medidor.
  ///
  /// In es, this message translates to:
  /// **'Gráfico de Medidor (Gauge)'**
  String get reporte_grafico_medidor;

  /// No description provided for @reporte_total_alertas.
  ///
  /// In es, this message translates to:
  /// **'Total de Alertas'**
  String get reporte_total_alertas;

  /// No description provided for @reporte_resumen_numerico.
  ///
  /// In es, this message translates to:
  /// **'Resumen numérico'**
  String get reporte_resumen_numerico;

  /// No description provided for @reporte_eventos_criticos.
  ///
  /// In es, this message translates to:
  /// **'Eventos Críticos'**
  String get reporte_eventos_criticos;

  /// No description provided for @reporte_tabla_logs.
  ///
  /// In es, this message translates to:
  /// **'Tabla detallada de registros'**
  String get reporte_tabla_logs;

  /// No description provided for @reporte_generar_pdf.
  ///
  /// In es, this message translates to:
  /// **'Generar PDF'**
  String get reporte_generar_pdf;

  /// No description provided for @reporte_exportar_csv.
  ///
  /// In es, this message translates to:
  /// **'Exportar CSV'**
  String get reporte_exportar_csv;

  /// No description provided for @cantidad_eventos_criticos.
  ///
  /// In es, this message translates to:
  /// **'Cantidad de eventos críticos'**
  String get cantidad_eventos_criticos;

  /// No description provided for @reporte_nota_tema.
  ///
  /// In es, this message translates to:
  /// **'El color de las gráficas se adaptarán al tema seleccionado dentro del PDF.'**
  String get reporte_nota_tema;

  /// No description provided for @reporte_nota_eventos_criticos.
  ///
  /// In es, this message translates to:
  /// **'Define el número máximo de registros de alertas que se incluirán en la tabla del reporte PDF.'**
  String get reporte_nota_eventos_criticos;

  /// No description provided for @alertas_filtro_todos.
  ///
  /// In es, this message translates to:
  /// **'Todos'**
  String get alertas_filtro_todos;

  /// No description provided for @alertas_filtro_invitaciones.
  ///
  /// In es, this message translates to:
  /// **'Equipo'**
  String get alertas_filtro_invitaciones;

  /// No description provided for @alertas_filtro_nivel.
  ///
  /// In es, this message translates to:
  /// **'Nivel'**
  String get alertas_filtro_nivel;

  /// No description provided for @alertas_filtro_ph.
  ///
  /// In es, this message translates to:
  /// **'pH'**
  String get alertas_filtro_ph;

  /// No description provided for @alertas_filtro_turbidez.
  ///
  /// In es, this message translates to:
  /// **'Turbidez'**
  String get alertas_filtro_turbidez;

  /// No description provided for @alertas_sin_notificaciones.
  ///
  /// In es, this message translates to:
  /// **'Sin notificaciones'**
  String get alertas_sin_notificaciones;

  /// No description provided for @alertas_filtro_alertas.
  ///
  /// In es, this message translates to:
  /// **'Alertas'**
  String get alertas_filtro_alertas;

  /// No description provided for @alertas_marcar_leidas.
  ///
  /// In es, this message translates to:
  /// **'Marcar todas como leídas'**
  String get alertas_marcar_leidas;

  /// No description provided for @alertas_eliminar_todas.
  ///
  /// In es, this message translates to:
  /// **'Eliminar todas'**
  String get alertas_eliminar_todas;

  /// No description provided for @alertas_invitacion_titulo.
  ///
  /// In es, this message translates to:
  /// **'Invitación a depósito'**
  String get alertas_invitacion_titulo;

  /// No description provided for @alertas_invitacion_descripcion.
  ///
  /// In es, this message translates to:
  /// **'Has sido invitado a colaborar en el depósito {name} como {role}.'**
  String alertas_invitacion_descripcion(Object name, Object role);

  /// No description provided for @alertas_rol_asignado.
  ///
  /// In es, this message translates to:
  /// **'Rol asignado: {role}'**
  String alertas_rol_asignado(Object role);

  /// No description provided for @miembros_filtro_invitaciones.
  ///
  /// In es, this message translates to:
  /// **'Invitaciones'**
  String get miembros_filtro_invitaciones;

  /// No description provided for @miembros_ingresar_correo.
  ///
  /// In es, this message translates to:
  /// **'Ingresa el correo y asigna rol'**
  String get miembros_ingresar_correo;

  /// No description provided for @miembros_rol_admin.
  ///
  /// In es, this message translates to:
  /// **'Administrador'**
  String get miembros_rol_admin;

  /// No description provided for @miembros_rol_propietario.
  ///
  /// In es, this message translates to:
  /// **'Propietario'**
  String get miembros_rol_propietario;

  /// No description provided for @miembros_rol_analista.
  ///
  /// In es, this message translates to:
  /// **'Analista'**
  String get miembros_rol_analista;

  /// No description provided for @umbrales_medidas_deposito.
  ///
  /// In es, this message translates to:
  /// **'Medidas del depósito'**
  String get umbrales_medidas_deposito;

  /// No description provided for @umbrales_medidas_desc.
  ///
  /// In es, this message translates to:
  /// **'Valores necesarios para calcular el nivel del depósito.'**
  String get umbrales_medidas_desc;

  /// No description provided for @umbrales_capacidad.
  ///
  /// In es, this message translates to:
  /// **'Capacidad del depósito'**
  String get umbrales_capacidad;

  /// No description provided for @umbrales_altura.
  ///
  /// In es, this message translates to:
  /// **'Altura del depósito'**
  String get umbrales_altura;

  /// No description provided for @umbrales_espacio_sensor.
  ///
  /// In es, this message translates to:
  /// **'Espacio entre sensor y depósito lleno'**
  String get umbrales_espacio_sensor;

  /// No description provided for @umbrales_espacio_sensor_desc.
  ///
  /// In es, this message translates to:
  /// **'Distancia entre el sensor de nivel instalado y el punto máximo de llenado (100%) del depósito.'**
  String get umbrales_espacio_sensor_desc;

  /// No description provided for @umbrales_desc.
  ///
  /// In es, this message translates to:
  /// **'Define los límites seguros para tu agua. Recibirás una alerta si el nivel baja o sube demasiado, si el pH sale del rango seguro (acidez o alcalinidad) o si la turbidez (suciedad o partículas suspendidas) supera el valor límite.'**
  String get umbrales_desc;

  /// No description provided for @umbrales_nivel_permitido.
  ///
  /// In es, this message translates to:
  /// **'Nivel permitido'**
  String get umbrales_nivel_permitido;

  /// No description provided for @umbrales_ph_optimo.
  ///
  /// In es, this message translates to:
  /// **'pH óptimo'**
  String get umbrales_ph_optimo;

  /// No description provided for @umbrales_turbidez_maxima.
  ///
  /// In es, this message translates to:
  /// **'Turbidez máxima'**
  String get umbrales_turbidez_maxima;

  /// No description provided for @deposito_sensores_instalados.
  ///
  /// In es, this message translates to:
  /// **'Sensores instalados'**
  String get deposito_sensores_instalados;

  /// No description provided for @deposito_sensores_desc.
  ///
  /// In es, this message translates to:
  /// **'Selecciona los sensores que tiene tu kit. Solo recibirás las mediciones y notificaciones de los sensores activos.'**
  String get deposito_sensores_desc;

  /// No description provided for @deposito_sensor_nivel_nombre.
  ///
  /// In es, this message translates to:
  /// **'Sensor de nivel'**
  String get deposito_sensor_nivel_nombre;

  /// No description provided for @deposito_sensor_turbidez_nombre.
  ///
  /// In es, this message translates to:
  /// **'Sensor de turbidez'**
  String get deposito_sensor_turbidez_nombre;

  /// No description provided for @deposito_sensor_ph_nombre.
  ///
  /// In es, this message translates to:
  /// **'Sensor de pH'**
  String get deposito_sensor_ph_nombre;

  /// No description provided for @deposito_sensor_nivel_desc.
  ///
  /// In es, this message translates to:
  /// **'Sensor HC-SR04'**
  String get deposito_sensor_nivel_desc;

  /// No description provided for @deposito_sensor_turbidez_desc.
  ///
  /// In es, this message translates to:
  /// **'Sensor TS300B'**
  String get deposito_sensor_turbidez_desc;

  /// No description provided for @deposito_sensor_ph_desc.
  ///
  /// In es, this message translates to:
  /// **'Sensor PH-4502C'**
  String get deposito_sensor_ph_desc;

  /// No description provided for @snackbar_invitacion_aceptada.
  ///
  /// In es, this message translates to:
  /// **'Invitación aceptada exitosamente'**
  String get snackbar_invitacion_aceptada;

  /// No description provided for @snackbar_invitacion_rechazada.
  ///
  /// In es, this message translates to:
  /// **'Invitación rechazada'**
  String get snackbar_invitacion_rechazada;

  /// No description provided for @snackbar_abandonar_deposito.
  ///
  /// In es, this message translates to:
  /// **'Abandonó con éxito el depósito'**
  String get snackbar_abandonar_deposito;

  /// No description provided for @snackbar_deposito_creado.
  ///
  /// In es, this message translates to:
  /// **'Depósito creado exitosamente'**
  String get snackbar_deposito_creado;

  /// No description provided for @snackbar_deposito_actualizado.
  ///
  /// In es, this message translates to:
  /// **'Depósito actualizado exitosamente'**
  String get snackbar_deposito_actualizado;

  /// No description provided for @snackbar_deposito_eliminado.
  ///
  /// In es, this message translates to:
  /// **'Depósito eliminado exitosamente'**
  String get snackbar_deposito_eliminado;

  /// No description provided for @snackbar_alertas_eliminadas.
  ///
  /// In es, this message translates to:
  /// **'Se eliminaron todas las notificaciones'**
  String get snackbar_alertas_eliminadas;

  /// No description provided for @snackbar_miembro_eliminado.
  ///
  /// In es, this message translates to:
  /// **'Se eliminó el miembro exitosamente'**
  String get snackbar_miembro_eliminado;

  /// No description provided for @snackbar_contrasena_restablecida.
  ///
  /// In es, this message translates to:
  /// **'Contraseña restablecida exitosamente'**
  String get snackbar_contrasena_restablecida;

  /// No description provided for @snackbar_usuario_registrado.
  ///
  /// In es, this message translates to:
  /// **'Usuario registrado exitosamente'**
  String get snackbar_usuario_registrado;

  /// No description provided for @snackbar_inicio_sesion_exitoso.
  ///
  /// In es, this message translates to:
  /// **'Inicio de sesión exitoso'**
  String get snackbar_inicio_sesion_exitoso;

  /// No description provided for @snackbar_error_correo.
  ///
  /// In es, this message translates to:
  /// **'Error: No se pudo abrir la aplicación de correo'**
  String get snackbar_error_correo;

  /// No description provided for @snackbar_csv_exportando.
  ///
  /// In es, this message translates to:
  /// **'Exportando datos, por favor espera...'**
  String get snackbar_csv_exportando;

  /// No description provided for @snackbar_usuario_eliminado.
  ///
  /// In es, this message translates to:
  /// **'Usuario eliminado exitosamente'**
  String get snackbar_usuario_eliminado;

  /// No description provided for @snackbar_csv_error.
  ///
  /// In es, this message translates to:
  /// **'Error: {message}'**
  String snackbar_csv_error(String message);

  /// No description provided for @snackbar_csv_sin_datos.
  ///
  /// In es, this message translates to:
  /// **'Error: No hay datos disponibles para el rango y sensores seleccionados.'**
  String get snackbar_csv_sin_datos;

  /// No description provided for @snackbar_perfil_actualizado.
  ///
  /// In es, this message translates to:
  /// **'Perfil actualizado'**
  String get snackbar_perfil_actualizado;

  /// No description provided for @snackbar_miembro_invitado_exitoso.
  ///
  /// In es, this message translates to:
  /// **'Miembro invitado exitosamente'**
  String get snackbar_miembro_invitado_exitoso;

  /// No description provided for @deposito_info_kit.
  ///
  /// In es, this message translates to:
  /// **'Información del kit'**
  String get deposito_info_kit;

  /// No description provided for @deposito_buscar_dispositivo.
  ///
  /// In es, this message translates to:
  /// **'Buscar dispositivo cercano'**
  String get deposito_buscar_dispositivo;

  /// No description provided for @deposito_kit_seleccionado.
  ///
  /// In es, this message translates to:
  /// **'Kit vinculado'**
  String get deposito_kit_seleccionado;

  /// No description provided for @deposito_cambiar_dispositivo.
  ///
  /// In es, this message translates to:
  /// **'Cambiar'**
  String get deposito_cambiar_dispositivo;

  /// No description provided for @deposito_ingreso_manual_mac.
  ///
  /// In es, this message translates to:
  /// **'Escribir dirección MAC'**
  String get deposito_ingreso_manual_mac;

  /// No description provided for @deposito_ocultar_manual_mac.
  ///
  /// In es, this message translates to:
  /// **'Ocultar campo MAC'**
  String get deposito_ocultar_manual_mac;

  /// No description provided for @deposito_manual_mac_desc.
  ///
  /// In es, this message translates to:
  /// **'Si tu kit no aparece en la búsqueda, puedes escribir su dirección MAC manualmente. Es un código único impreso en el dispositivo.'**
  String get deposito_manual_mac_desc;

  /// No description provided for @deposito_ip_label.
  ///
  /// In es, this message translates to:
  /// **'Dirección MAC'**
  String get deposito_ip_label;

  /// No description provided for @deposito_ip_hint.
  ///
  /// In es, this message translates to:
  /// **'Ej. A4:CF:12:89:B0:12'**
  String get deposito_ip_hint;

  /// No description provided for @deposito_ingresa_nombre.
  ///
  /// In es, this message translates to:
  /// **'Nombre para identificar tu depósito de agua.'**
  String get deposito_ingresa_nombre;

  /// No description provided for @deposito_nombre_hint.
  ///
  /// In es, this message translates to:
  /// **'Ej. Tinaco Principal'**
  String get deposito_nombre_hint;

  /// No description provided for @detalles_tab_registros.
  ///
  /// In es, this message translates to:
  /// **'Registros'**
  String get detalles_tab_registros;

  /// No description provided for @detalles_tab_reportes.
  ///
  /// In es, this message translates to:
  /// **'Reportes'**
  String get detalles_tab_reportes;

  /// No description provided for @detalles_historial.
  ///
  /// In es, this message translates to:
  /// **'Historial'**
  String get detalles_historial;

  /// No description provided for @detalles_capacidad.
  ///
  /// In es, this message translates to:
  /// **'Capacidad'**
  String get detalles_capacidad;

  /// No description provided for @detalles_valor_actual.
  ///
  /// In es, this message translates to:
  /// **'Valor actual'**
  String get detalles_valor_actual;

  /// No description provided for @detalles_diario.
  ///
  /// In es, this message translates to:
  /// **'Día'**
  String get detalles_diario;

  /// No description provided for @detalles_semanal.
  ///
  /// In es, this message translates to:
  /// **'Semana'**
  String get detalles_semanal;

  /// No description provided for @detalles_mensual.
  ///
  /// In es, this message translates to:
  /// **'Mes'**
  String get detalles_mensual;

  /// No description provided for @validar_campo_requerido.
  ///
  /// In es, this message translates to:
  /// **'Campo requerido'**
  String get validar_campo_requerido;

  /// No description provided for @validar_numero_invalido.
  ///
  /// In es, this message translates to:
  /// **'Número inválido'**
  String get validar_numero_invalido;

  /// No description provided for @validar_correo_invalido.
  ///
  /// In es, this message translates to:
  /// **'Correo inválido'**
  String get validar_correo_invalido;

  /// No description provided for @validar_contrasena_invalida.
  ///
  /// In es, this message translates to:
  /// **'Contraseña no cumple los requisitos'**
  String get validar_contrasena_invalida;

  /// No description provided for @validar_mac_invalida.
  ///
  /// In es, this message translates to:
  /// **'Dirección MAC inválida'**
  String get validar_mac_invalida;

  /// No description provided for @acerca_version.
  ///
  /// In es, this message translates to:
  /// **'Versión {version} (Build {build})'**
  String acerca_version(String version, String build);

  /// No description provided for @acerca_proposito_titulo.
  ///
  /// In es, this message translates to:
  /// **'Propósito'**
  String get acerca_proposito_titulo;

  /// No description provided for @acerca_proposito_desc.
  ///
  /// In es, this message translates to:
  /// **'AquaSteward es un sistema diseñado para el monitoreo del nivel y calidad del agua en tiempo real utilizando Internet de las Cosas, promoviendo una gestión eficiente y responsable de los recursos hídricos.'**
  String get acerca_proposito_desc;

  /// No description provided for @acerca_creditos_titulo.
  ///
  /// In es, this message translates to:
  /// **'Créditos y Desarrollo'**
  String get acerca_creditos_titulo;

  /// No description provided for @acerca_creditos_desarrollado_por.
  ///
  /// In es, this message translates to:
  /// **'Desarrollado por:'**
  String get acerca_creditos_desarrollado_por;

  /// No description provided for @acerca_creditos_institucion.
  ///
  /// In es, this message translates to:
  /// **'Institución:'**
  String get acerca_creditos_institucion;

  /// No description provided for @acerca_creditos_universidad.
  ///
  /// In es, this message translates to:
  /// **'Universidad Linda Vista'**
  String get acerca_creditos_universidad;

  /// No description provided for @acerca_creditos_facultad.
  ///
  /// In es, this message translates to:
  /// **'Facultad:'**
  String get acerca_creditos_facultad;

  /// No description provided for @acerca_creditos_facultad_nombre.
  ///
  /// In es, this message translates to:
  /// **'Ingeniería en Desarrollo de Software'**
  String get acerca_creditos_facultad_nombre;

  /// No description provided for @acerca_software_titulo.
  ///
  /// In es, this message translates to:
  /// **'Licencias'**
  String get acerca_software_titulo;

  /// No description provided for @acerca_software_licencias.
  ///
  /// In es, this message translates to:
  /// **'Licencias de Código Abierto'**
  String get acerca_software_licencias;

  /// No description provided for @acerca_privacidad_titulo.
  ///
  /// In es, this message translates to:
  /// **'Política de Privacidad'**
  String get acerca_privacidad_titulo;

  /// No description provided for @acerca_privacidad_subtitulo.
  ///
  /// In es, this message translates to:
  /// **'Información sobre el manejo y protección de datos'**
  String get acerca_privacidad_subtitulo;

  /// No description provided for @privacidad_introduccion.
  ///
  /// In es, this message translates to:
  /// **'Este aviso de privacidad establece el compromiso de AquaSteward con la protección de la información, explicando de manera transparente cómo se manejan, guardan y cuidan los datos personales en la plataforma.'**
  String get privacidad_introduccion;

  /// No description provided for @privacidad_sec1_titulo.
  ///
  /// In es, this message translates to:
  /// **'1. ¿Qué información se recopila?'**
  String get privacidad_sec1_titulo;

  /// No description provided for @privacidad_sec1_desc.
  ///
  /// In es, this message translates to:
  /// **'Para proporcionar las funciones de monitoreo y gestión de agua, la aplicación recopila la siguiente información proporcionada por el usuario al registrarse y configurar el sistema:\n• Datos de Cuenta: Nombre completo, correo electrónico y contraseña cifrada de forma segura.\n• Datos de Depósitos y Dispositivos IoT: Nombres de depósitos, dimensiones físicas, límites de alertas y el identificador o dirección MAC del kit con los sensores.\n• Lecturas de Calidad de Agua: Mediciones periódicas de nivel de agua, pH y turbidez.\n• Datos de Equipo: Direcciones de correo e invitaciones para colaborar con otros miembros bajo roles específicos (propietario, administrador o analista).'**
  String get privacidad_sec1_desc;

  /// No description provided for @privacidad_sec2_titulo.
  ///
  /// In es, this message translates to:
  /// **'2. ¿Cómo se utiliza la información?'**
  String get privacidad_sec2_titulo;

  /// No description provided for @privacidad_sec2_desc.
  ///
  /// In es, this message translates to:
  /// **'La información obtenida se emplea exclusivamente para el funcionamiento interno de la plataforma, específicamente para:\n• Mostrar el estado de los depósitos de agua, tanto en tiempo real como en sus registros históricos.\n• Emitir notificaciones de alerta ante variaciones críticas en el nivel, pH o turbidez.\n• Gestionar los permisos de acceso y control de los miembros del equipo de trabajo.\n• Permitir la generación de reportes detallados en formatos PDF y exportaciones CSV.'**
  String get privacidad_sec2_desc;

  /// No description provided for @privacidad_sec3_titulo.
  ///
  /// In es, this message translates to:
  /// **'3. Compartición de Datos y Prácticas de Privacidad'**
  String get privacidad_sec3_titulo;

  /// No description provided for @privacidad_sec3_desc.
  ///
  /// In es, this message translates to:
  /// **'AquaSteward no vende, alquila ni comparte los datos personales con empresas de análisis, redes publicitarias u otros terceros para fines comerciales.\n\nPara garantizar esta privacidad, la plataforma establece las siguientes restricciones operativas:\n• No utiliza cookies de seguimiento ni herramientas para rastrear el comportamiento del usuario fuera de la aplicación.\n• No recopila datos de ubicación GPS precisa en tiempo real bajo ninguna circunstancia.\n• No emplea tecnologías de Inteligencia Artificial (IA) orientadas a la elaboración de perfiles.\n\nLa única integración externa de la aplicación es con Firebase Cloud Messaging (Google). Esta conexión técnica es estrictamente necesaria y se utiliza exclusivamente para enviar notificaciones push en tiempo real al dispositivo, ya sea cuando los parámetros de agua superen los límites configurados o cuando existan actualizaciones en un depósito compartido.'**
  String get privacidad_sec3_desc;

  /// No description provided for @privacidad_firebase_link.
  ///
  /// In es, this message translates to:
  /// **'Política de Privacidad de Firebase (Google)'**
  String get privacidad_firebase_link;

  /// No description provided for @privacidad_sec4_titulo.
  ///
  /// In es, this message translates to:
  /// **'4. Retención de Datos y Derechos del Usuario'**
  String get privacidad_sec4_titulo;

  /// No description provided for @privacidad_sec4_desc.
  ///
  /// In es, this message translates to:
  /// **'Los datos personales se conservan únicamente mientras la cuenta del usuario permanezca activa. El titular de la información tiene control total sobre sus datos y cuenta con los siguientes derechos:\n• Acceso y Actualización: Es posible consultar o actualizar la información del perfil y de los depósitos directamente desde la configuración de la aplicación.\n• Eliminación: El usuario puede eliminar su cuenta de manera directa desde la aplicación, lo cual elimina de forma definitiva todos sus datos asociados del sistema.'**
  String get privacidad_sec4_desc;

  /// No description provided for @privacidad_sec5_titulo.
  ///
  /// In es, this message translates to:
  /// **'5. Seguridad de la Información'**
  String get privacidad_sec5_titulo;

  /// No description provided for @privacidad_sec5_desc.
  ///
  /// In es, this message translates to:
  /// **'Se implementan rigurosas medidas de seguridad técnicas para proteger los datos contra accesos no autorizados. Esto incluye el almacenamiento cifrado de contraseñas mediante algoritmos hash seguros (bcrypt) y comunicación cifrada en tránsito mediante protocolos seguros (HTTPS, WebSockets).'**
  String get privacidad_sec5_desc;

  /// No description provided for @privacidad_sec6_titulo.
  ///
  /// In es, this message translates to:
  /// **'6. Publicidad'**
  String get privacidad_sec6_titulo;

  /// No description provided for @privacidad_sec6_desc.
  ///
  /// In es, this message translates to:
  /// **'AquaSteward está diseñada para ser una herramienta limpia y funcional; por lo tanto, no cuenta con anuncios publicitarios de ningún tipo.'**
  String get privacidad_sec6_desc;

  /// No description provided for @privacidad_sec7_titulo.
  ///
  /// In es, this message translates to:
  /// **'7. Cambios a esta política'**
  String get privacidad_sec7_titulo;

  /// No description provided for @privacidad_sec7_desc.
  ///
  /// In es, this message translates to:
  /// **'Esta Política de Privacidad puede actualizarse o modificarse según sea necesario. Cualquier modificación significativa será notificada dentro de la aplicación y el texto actualizado se reflejará en esta misma sección.'**
  String get privacidad_sec7_desc;

  /// No description provided for @privacidad_sec8_titulo.
  ///
  /// In es, this message translates to:
  /// **'8. Contacto'**
  String get privacidad_sec8_titulo;

  /// No description provided for @privacidad_sec8_desc.
  ///
  /// In es, this message translates to:
  /// **'Para cualquier duda sobre esta Política de Privacidad o el tratamiento de los datos, el contacto es: jonathan.juarez@ulv.edu.mx'**
  String get privacidad_sec8_desc;

  /// No description provided for @tiempo_ahora.
  ///
  /// In es, this message translates to:
  /// **'Ahora'**
  String get tiempo_ahora;

  /// No description provided for @tiempo_hace_minutos.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Hace 1 minuto} other{Hace {count} minutos}}'**
  String tiempo_hace_minutos(int count);

  /// No description provided for @tiempo_hace_horas.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Hace 1 hora} other{Hace {count} horas}}'**
  String tiempo_hace_horas(int count);

  /// No description provided for @tiempo_hace_dias.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Hace 1 día} other{Hace {count} días}}'**
  String tiempo_hace_dias(int count);

  /// No description provided for @tiempo_hace_semanas.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Hace 1 semana} other{Hace {count} semanas}}'**
  String tiempo_hace_semanas(int count);

  /// No description provided for @tiempo_hace_meses.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Hace 1 mes} other{Hace {count} meses}}'**
  String tiempo_hace_meses(int count);

  /// No description provided for @csv_dialogo_titulo.
  ///
  /// In es, this message translates to:
  /// **'Exportar CSV'**
  String get csv_dialogo_titulo;

  /// No description provided for @csv_seleccionar_sensores.
  ///
  /// In es, this message translates to:
  /// **'Selecciona los sensores a exportar:'**
  String get csv_seleccionar_sensores;

  /// No description provided for @csv_rango_temporal.
  ///
  /// In es, this message translates to:
  /// **'Rango temporal:'**
  String get csv_rango_temporal;

  /// No description provided for @csv_rango_dia.
  ///
  /// In es, this message translates to:
  /// **'Hoy'**
  String get csv_rango_dia;

  /// No description provided for @csv_rango_semana.
  ///
  /// In es, this message translates to:
  /// **'Semana actual'**
  String get csv_rango_semana;

  /// No description provided for @csv_rango_mes.
  ///
  /// In es, this message translates to:
  /// **'Mes actual'**
  String get csv_rango_mes;

  /// No description provided for @csv_todos.
  ///
  /// In es, this message translates to:
  /// **'Todos los sensores'**
  String get csv_todos;

  /// No description provided for @estado_error_lectura.
  ///
  /// In es, this message translates to:
  /// **'Error de lectura'**
  String get estado_error_lectura;

  /// No description provided for @estado_muy_acido.
  ///
  /// In es, this message translates to:
  /// **'Muy ácido'**
  String get estado_muy_acido;

  /// No description provided for @estado_acido.
  ///
  /// In es, this message translates to:
  /// **'Ácido'**
  String get estado_acido;

  /// No description provided for @estado_optimo.
  ///
  /// In es, this message translates to:
  /// **'Óptimo'**
  String get estado_optimo;

  /// No description provided for @estado_alcalino.
  ///
  /// In es, this message translates to:
  /// **'Alcalino'**
  String get estado_alcalino;

  /// No description provided for @estado_muy_alcalino.
  ///
  /// In es, this message translates to:
  /// **'Muy alcalino'**
  String get estado_muy_alcalino;

  /// No description provided for @estado_ideal.
  ///
  /// In es, this message translates to:
  /// **'Ideal'**
  String get estado_ideal;

  /// No description provided for @estado_aceptable.
  ///
  /// In es, this message translates to:
  /// **'Aceptable'**
  String get estado_aceptable;

  /// No description provided for @estado_turbio.
  ///
  /// In es, this message translates to:
  /// **'Turbio'**
  String get estado_turbio;

  /// No description provided for @estado_muy_turbio.
  ///
  /// In es, this message translates to:
  /// **'Muy turbio'**
  String get estado_muy_turbio;

  /// No description provided for @pantalla_detalles_titulo.
  ///
  /// In es, this message translates to:
  /// **'Detalle del depósito'**
  String get pantalla_detalles_titulo;

  /// No description provided for @ubicacion_deposito.
  ///
  /// In es, this message translates to:
  /// **'Ubicación del depósito'**
  String get ubicacion_deposito;

  /// No description provided for @ubicacion_no_disponible.
  ///
  /// In es, this message translates to:
  /// **'Ubicación no disponible'**
  String get ubicacion_no_disponible;

  /// No description provided for @permiso_ubicacion_titulo.
  ///
  /// In es, this message translates to:
  /// **'Permiso de ubicación'**
  String get permiso_ubicacion_titulo;

  /// No description provided for @permiso_ubicacion_contenido.
  ///
  /// In es, this message translates to:
  /// **'Para mostrar tu posición respecto al depósito en el mapa, habilita la ubicación en la configuración.'**
  String get permiso_ubicacion_contenido;

  /// No description provided for @deposito_ubicacion_desc.
  ///
  /// In es, this message translates to:
  /// **'Guarda las coordenadas geográficas del depósito para visualizarlo en el mapa.'**
  String get deposito_ubicacion_desc;

  /// No description provided for @ubicacion_configurada.
  ///
  /// In es, this message translates to:
  /// **'Coordenadas guardadas'**
  String get ubicacion_configurada;

  /// No description provided for @deposito_sin_ubicacion.
  ///
  /// In es, this message translates to:
  /// **'Sin ubicación establecida'**
  String get deposito_sin_ubicacion;

  /// No description provided for @ubicacion_obtener.
  ///
  /// In es, this message translates to:
  /// **'Obtener mi ubicación'**
  String get ubicacion_obtener;

  /// No description provided for @ubicacion_actualizar.
  ///
  /// In es, this message translates to:
  /// **'Actualizar'**
  String get ubicacion_actualizar;

  /// No description provided for @ubicacion_obtenida_exito.
  ///
  /// In es, this message translates to:
  /// **'Ubicación obtenida con éxito'**
  String get ubicacion_obtenida_exito;

  /// No description provided for @ubicacion_error_obtener.
  ///
  /// In es, this message translates to:
  /// **'No se pudo obtener la ubicación actual'**
  String get ubicacion_error_obtener;

  /// No description provided for @comun_anterior.
  ///
  /// In es, this message translates to:
  /// **'Anterior'**
  String get comun_anterior;

  /// No description provided for @comun_siguiente.
  ///
  /// In es, this message translates to:
  /// **'Siguiente'**
  String get comun_siguiente;

  /// No description provided for @comun_volver.
  ///
  /// In es, this message translates to:
  /// **'Volver'**
  String get comun_volver;

  /// No description provided for @auth_hero_titulo.
  ///
  /// In es, this message translates to:
  /// **'Monitoreo inteligente del agua en tiempo real'**
  String get auth_hero_titulo;

  /// No description provided for @eliminar_cuenta_subtitulo.
  ///
  /// In es, this message translates to:
  /// **'¿Qué perderás al eliminar tu cuenta?'**
  String get eliminar_cuenta_subtitulo;

  /// No description provided for @eliminar_cuenta_perdida_1.
  ///
  /// In es, this message translates to:
  /// **'Todos tus depósitos registrados y configuraciones de sensores.'**
  String get eliminar_cuenta_perdida_1;

  /// No description provided for @eliminar_cuenta_perdida_2.
  ///
  /// In es, this message translates to:
  /// **'El historial completo de lecturas, gráficas y reportes.'**
  String get eliminar_cuenta_perdida_2;

  /// No description provided for @eliminar_cuenta_perdida_3.
  ///
  /// In es, this message translates to:
  /// **'Tus alertas, notificaciones y membresías en equipos.'**
  String get eliminar_cuenta_perdida_3;

  /// No description provided for @eliminar_cuenta_perdida_4.
  ///
  /// In es, this message translates to:
  /// **'El acceso a tu cuenta de forma permanente e irreversible.'**
  String get eliminar_cuenta_perdida_4;

  /// No description provided for @password_debil.
  ///
  /// In es, this message translates to:
  /// **'Débil'**
  String get password_debil;

  /// No description provided for @password_media.
  ///
  /// In es, this message translates to:
  /// **'Media'**
  String get password_media;

  /// No description provided for @password_fuerte.
  ///
  /// In es, this message translates to:
  /// **'Fuerte'**
  String get password_fuerte;

  /// No description provided for @deposito_paso_identidad.
  ///
  /// In es, this message translates to:
  /// **'Identidad'**
  String get deposito_paso_identidad;

  /// No description provided for @deposito_paso_medidas.
  ///
  /// In es, this message translates to:
  /// **'Medidas'**
  String get deposito_paso_medidas;

  /// No description provided for @deposito_paso_umbrales.
  ///
  /// In es, this message translates to:
  /// **'Umbrales'**
  String get deposito_paso_umbrales;

  /// No description provided for @comun_exportar.
  ///
  /// In es, this message translates to:
  /// **'Exportar'**
  String get comun_exportar;

  /// No description provided for @comun_generar.
  ///
  /// In es, this message translates to:
  /// **'Generar'**
  String get comun_generar;

  /// No description provided for @csv_nota_desc.
  ///
  /// In es, this message translates to:
  /// **'Descarga el historial de lecturas en formato CSV.'**
  String get csv_nota_desc;

  /// No description provided for @pdf_nota_desc.
  ///
  /// In es, this message translates to:
  /// **'Configura y genera un reporte en PDF.'**
  String get pdf_nota_desc;

  /// No description provided for @miembros_agregar_titulo.
  ///
  /// In es, this message translates to:
  /// **'Agregar miembro'**
  String get miembros_agregar_titulo;

  /// No description provided for @alertas_desc.
  ///
  /// In es, this message translates to:
  /// **'Toca una alerta para editarla o agrega hasta 4 por sensor.'**
  String get alertas_desc;

  /// No description provided for @alertas_editar_titulo.
  ///
  /// In es, this message translates to:
  /// **'Editar alerta de {sensor}'**
  String alertas_editar_titulo(Object sensor);

  /// No description provided for @alertas_nueva_titulo.
  ///
  /// In es, this message translates to:
  /// **'Nueva alerta de {sensor}'**
  String alertas_nueva_titulo(Object sensor);

  /// No description provided for @alertas_eliminar.
  ///
  /// In es, this message translates to:
  /// **'Eliminar alerta'**
  String get alertas_eliminar;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
