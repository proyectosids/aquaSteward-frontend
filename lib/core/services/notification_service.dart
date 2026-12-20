import 'dart:async';
import 'dart:convert';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter/foundation.dart';

// Handler de mensajes en segundo plano. Debe ser una función global y estar anotada con @pragma('vm:entry-point').
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {}

// Servicio singleton para gestionar notificaciones push (FCM) y notificaciones locales.
class NotificationService {
  // Constructor privado del patrón Singleton para evitar instanciaciones externas.
  NotificationService._internal();

  // Instancia única y global del servicio accesible desde cualquier punto de la aplicación.
  static final NotificationService instance = NotificationService._internal();

  // Cliente del SDK de Firebase Messaging encargado de la comunicación con la nube.
  final FirebaseMessaging _fcm = FirebaseMessaging.instance;

  // Plugin encargado de renderizar y mostrar notificaciones locales flotantes en primer plano.
  final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  // StreamController broadcast para transmitir notificaciones recibidas en tiempo real dentro del estado de la app.
  final StreamController<RemoteMessage> _messageStreamController =
      StreamController<RemoteMessage>.broadcast();

  // Stream público para escuchar la llegada de notificaciones en primer plano.
  Stream<RemoteMessage> get onMessageReceived =>
      _messageStreamController.stream;

  // Stream para navegar al tocar una notificación (primer plano, fondo o cerrada).
  final StreamController<Map<String, dynamic>> _tapStreamController =
      StreamController<Map<String, dynamic>>.broadcast();
  Stream<Map<String, dynamic>> get onNotificationTap =>
      _tapStreamController.stream;
  Map<String, dynamic>? _pendingTapData;

  Map<String, dynamic>? peekPendingTap() => _pendingTapData;

  Map<String, dynamic>? consumePendingTap() {
    final data = _pendingTapData;
    _pendingTapData = null;
    return data;
  }

  bool _initialized = false;

  // Canal de notificaciones para Android (alta importancia)
  static const AndroidNotificationChannel _channel = AndroidNotificationChannel(
    'high_importance_channel', // id
    'Notificaciones de Alta Importancia', // title
    description:
        'Este canal se usa para notificaciones importantes del sistema.',
    importance: Importance.max,
  );

  // Inicializa los servicios de notificaciones (Firebase Messaging y Notificaciones Locales).
  Future<void> initialize() async {
    if (_initialized) return;
    _initialized = true;
    // Configura el handler de segundo plano
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

    // Inicialización de Notificaciones Locales para Android e iOS
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const DarwinInitializationSettings initializationSettingsDarwin =
        DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        );

    const InitializationSettings initializationSettings =
        InitializationSettings(
          android: initializationSettingsAndroid,
          iOS: initializationSettingsDarwin,
        );

    await _localNotifications.initialize(
      settings: initializationSettings,
      onDidReceiveNotificationResponse: _onDidReceiveNotificationResponse,
    );

    // Crear el canal de notificaciones en Android
    await _localNotifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(_channel);

    // Configurar la escucha de mensajes en primer plano (Foreground)
    FirebaseMessaging.onMessage.listen(_onForegroundMessage);

    // Configurar la escucha al hacer clic en una notificación cuando la app está en segundo plano o cerrada
    FirebaseMessaging.onMessageOpenedApp.listen(_onMessageOpenedApp);

    // Manejar el caso de que la app se abra desde una notificación terminada
    final RemoteMessage? initialMessage = await _fcm.getInitialMessage();
    if (initialMessage != null) {
      _handleNotificationClick(initialMessage.data);
    }
  }

  // Solicita permisos de notificación al usuario.
  Future<bool> requestPermissions() async {
    final NotificationSettings settings = await _fcm.requestPermission(
      alert: true,
      badge: true,
      sound: true,
      provisional: false,
    );

    return settings.authorizationStatus == AuthorizationStatus.authorized;
  }

  // Obtiene el token FCM único del dispositivo.
  Future<String?> getToken() async {
    try {
      return await _fcm.getToken();
    } catch (_) {
      return null;
    }
  }

  // Stream para escuchar cambios o actualizaciones del token FCM.
  Stream<String> get onTokenRefresh => _fcm.onTokenRefresh;

  // Maneja notificaciones recibidas con la app abierta (Foreground).
  void _onForegroundMessage(RemoteMessage message) {
    _messageStreamController.add(message);
    final RemoteNotification? notification = message.notification;
    final AndroidNotification? android = message.notification?.android;

    if (notification != null && android != null && !kIsWeb) {
      final String? tag = message.data['tag']?.toString();
      final int notificationId =
          (tag ?? '${notification.title}:${notification.body}').hashCode &
          0x7fffffff;
      _localNotifications.show(
        id: notificationId,
        title: notification.title,
        body: notification.body,
        notificationDetails: NotificationDetails(
          android: AndroidNotificationDetails(
            _channel.id,
            _channel.name,
            channelDescription: _channel.description,
            icon: android.smallIcon ?? '@mipmap/ic_launcher',
            tag: tag,
          ),
          iOS: const DarwinNotificationDetails(
            presentAlert: true,
            presentBadge: true,
            presentSound: true,
          ),
        ),
        payload: jsonEncode(message.data),
      );
    }
  }

  // Maneja el clic en notificaciones cuando la app estaba en segundo plano.
  void _onMessageOpenedApp(RemoteMessage message) {
    _handleNotificationClick(message.data);
  }

  // Maneja el clic en una notificación local flotante producida en primer plano.
  void _onDidReceiveNotificationResponse(NotificationResponse details) {
    final raw = details.payload;
    if (raw == null || raw.isEmpty) return;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) _handleNotificationClick(decoded);
    } catch (_) {}
  }

  // Procesa los datos adjuntos de la notificación cliqueada.
  void _handleNotificationClick(Map<String, dynamic> data) {
    if (data.isEmpty) return;
    if (_tapStreamController.hasListener) {
      _tapStreamController.add(data);
    } else {
      _pendingTapData = data;
    }
  }
}
