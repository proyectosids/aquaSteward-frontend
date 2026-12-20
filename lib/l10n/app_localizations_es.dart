// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get comun_guardar => 'Guardar';

  @override
  String get comun_cancelar => 'Cancelar';

  @override
  String get comun_eliminar => 'Eliminar';

  @override
  String get comun_confirmar => 'Confirmar';

  @override
  String comun_error(Object message) {
    return 'Ha ocurrido un error: $message';
  }

  @override
  String get comun_cargando => 'Cargando...';

  @override
  String get comun_miembros => 'Miembros';

  @override
  String get comun_deposito => 'Depósito';

  @override
  String get comun_umbrales => 'Umbrales';

  @override
  String get comun_abandonar => 'Abandonar';

  @override
  String comun_rango(Object max, Object min, Object unit) {
    return 'Rango: $min - $max $unit';
  }

  @override
  String get comun_horas => 'Horas';

  @override
  String get comun_dias => 'Días';

  @override
  String get logo_nombre => 'AquaSteward';

  @override
  String get logo_slogan => 'Monitoreo Inteligente del Agua';

  @override
  String get button_deposito => 'Depósitos';

  @override
  String get button_perfil => 'Perfil';

  @override
  String get red_sin_conexion => 'Sin conexión a internet';

  @override
  String get red_conexion_restaurada => 'Conexión a internet restaurada';

  @override
  String get dialogo_salida =>
      '¿Estás seguro que deseas salir de este espacio?';

  @override
  String get dialogo_salida_titulo => 'Salir de AquaSteward';

  @override
  String get dialogo_eliminar_deposito =>
      '¿Estás seguro que deseas eliminar este depósito?';

  @override
  String get dialogo_eliminar_deposito_titulo => 'Eliminar depósito';

  @override
  String get dialogo_abandonar_equipo =>
      '¿Estás seguro que deseas abandonar este equipo?';

  @override
  String get dialogo_abandonar_equipo_titulo => 'Abandonar equipo';

  @override
  String get dialogo_eliminar_cuenta =>
      '¿Estás seguro que deseas eliminar tu cuenta?';

  @override
  String get dialogo_eliminar_cuenta_titulo => 'Eliminar cuenta';

  @override
  String get dialogo_cerrar_sesion => '¿Estás seguro que deseas cerrar sesión?';

  @override
  String get dialogo_cerrar_sesion_titulo => 'Cerrar sesión';

  @override
  String get dialogo_eliminar_alertas =>
      '¿Estás seguro que deseas eliminar todas las alertas?';

  @override
  String get dialogo_eliminar_alertas_titulo => 'Eliminar alertas';

  @override
  String get dialogo_presiona_nuevamente_salir => 'Desliza de nuevo para salir';

  @override
  String get titulo_dashboard => 'Depósitos';

  @override
  String get titulo_soporte => 'Soporte';

  @override
  String get titulo_acerca_de => 'Acerca de';

  @override
  String get titulo_perfil => 'Perfil';

  @override
  String get titulo_manual_usuario => 'Manual de usuario';

  @override
  String get titulo_contactar_soporte => 'Contactar Soporte';

  @override
  String get titulo_reportes => 'Reportes';

  @override
  String get titulo_alertas => 'Notificaciones';

  @override
  String titulo_detalles_sensor(Object sensorName) {
    return 'Detalles de $sensorName';
  }

  @override
  String get titulo_vista_previa_pdf => 'Vista Previa de Reporte';

  @override
  String get titulo_reporte_pdf => 'Reporte de AquaSteward';

  @override
  String get titulo_dispositivos_cercanos => 'Dispositivos Cercanos';

  @override
  String get dispositivos_buscando => 'Buscando dispositivos en tu red...';

  @override
  String get dispositivos_no_encontrados =>
      'No se encontraron kits en esta red';

  @override
  String get dispositivos_reintentar => 'Volver a buscar';

  @override
  String get dispositivos_ayuda_red =>
      'Asegúrate de que tu teléfono y el kit estén en la misma red Wi-Fi (2.4 GHz).';

  @override
  String get dispositivos_conectar => 'Seleccionar';

  @override
  String get auth_iniciar_sesion => 'Iniciar sesión';

  @override
  String get auth_registrarse => 'Registrarse';

  @override
  String get auth_correo => 'Correo electrónico';

  @override
  String get auth_contrasena => 'Contraseña';

  @override
  String get auth_nombre => 'Nombre';

  @override
  String get auth_apellido => 'Apellido';

  @override
  String get auth_olvido_contrasena => '¿Olvidaste tu contraseña?';

  @override
  String get auth_no_tiene_cuenta => '¿No tienes cuenta?';

  @override
  String get auth_tiene_cuenta => '¿Tienes cuenta?';

  @override
  String get auth_confirmar_codigo => 'Confirmar código';

  @override
  String get auth_ingresa_codigo =>
      'Ingresa el código de 4 dígitos enviado a tu correo (revisa también spam).';

  @override
  String get auth_no_recibiste => '¿No lo recibiste?';

  @override
  String get auth_reenviar => 'Reenviar';

  @override
  String get auth_cambiar_contrasena => 'Cambiar contraseña';

  @override
  String get perfil_titulo => 'Perfil';

  @override
  String get perfil_nombre => 'Nombre';

  @override
  String get perfil_apellido => 'Apellido';

  @override
  String get perfil_ajustes_cuenta => 'Configuración de Cuenta';

  @override
  String get perfil_personalizacion => 'Personalización';

  @override
  String get perfil_tema_idioma => 'Tema e Idioma';

  @override
  String get perfil_cambiar_contrasenia => 'Cambiar contraseña';

  @override
  String perfil_cambiar_dialogo_titulo(Object field) {
    return 'Cambiar $field';
  }

  @override
  String get perfil_editar_titulo => 'Editar perfil';

  @override
  String get perfil_tema => 'Tema';

  @override
  String get perfil_tema_sistema => 'Sistema';

  @override
  String get perfil_tema_claro => 'Claro';

  @override
  String get perfil_tema_oscuro => 'Oscuro';

  @override
  String get perfil_idioma => 'Idioma';

  @override
  String get perfil_espanol => 'Español';

  @override
  String get perfil_ingles => 'Inglés';

  @override
  String get dashboard_titulo => 'Mis Depósitos';

  @override
  String get dashboard_estado => 'Estado:';

  @override
  String get dashboard_sin_depositos => 'No hay depósitos agregados';

  @override
  String get dashboard_agregar_deposito => 'Agregar depósito';

  @override
  String get dashboard_nota_tarjetas =>
      'Toca una tarjeta para consultar sus detalles';

  @override
  String get sensor_nivel => 'Nivel';

  @override
  String get sensor_ph => 'pH';

  @override
  String get sensor_turbidez => 'Turbidez';

  @override
  String sensor_valor_pantalla(Object sensorName, Object value) {
    return 'El valor de $sensorName es $value';
  }

  @override
  String get soporte_titulo => 'Soporte';

  @override
  String get soporte_manual => 'Manual de usuario';

  @override
  String get soporte_acerca_de => 'Acerca de';

  @override
  String get soporte_preguntas_frecuentes => 'Preguntas Frecuentes';

  @override
  String get soporte_faq_p1 => '1. ¿Qué significa la turbidez del agua?';

  @override
  String get soporte_faq_r1 =>
      'La turbidez indica la cantidad de partículas presentes en el agua. Un valor alto puede afectar la calidad.';

  @override
  String get soporte_faq_p2 => '2. ¿Qué significa el pH del agua?';

  @override
  String get soporte_faq_r2 =>
      'El pH indica la acidez o alcalinidad del agua. Un valor alto puede afectar la calidad.';

  @override
  String get soporte_faq_p3 =>
      '3. ¿Por qué recibo notificaciones de nivel de agua?';

  @override
  String get soporte_faq_r3 =>
      'Se envían alertas cuando el nivel se acerca al límite establecido en la configuración.';

  @override
  String get soporte_faq_p4 => '4. ¿Cómo asigno límites y umbrales?';

  @override
  String get soporte_faq_r4 =>
      'Asignando límites y umbrales al momento de crear o modificar un depósito.';

  @override
  String get soporte_faq_p5 => '5. ¿Qué hago si no recibo notificaciones?';

  @override
  String get soporte_faq_r5 =>
      'Verifica tu conexión y que las notificaciones estén activadas tanto en la app como en el sistema operativo.';

  @override
  String get soporte_faq_p6 =>
      '6. ¿Con qué frecuencia se actualizan las lecturas?';

  @override
  String get soporte_faq_r6 =>
      'Los sensores envían datos en tiempo real, con un tiempo de actualización de 5 segundos.';

  @override
  String get soporte_contacto_ayuda => '¿Necesitas más ayuda?';

  @override
  String get soporte_contacto_desc =>
      'Si no encontraste lo que buscabas, nuestro equipo de soporte técnico está listo para ayudarte.';

  @override
  String get soporte_contacto_boton => 'Contactar Soporte';

  @override
  String get manual_guia_basica => 'Guía básica';

  @override
  String get manual_roles_titulo => '1. Roles y Permisos del Depósito';

  @override
  String get manual_roles_desc =>
      'AquaSteward organiza la colaboración según 3 roles jerárquicos:\n• Analista: Monitoreo activo. Puede visualizar lecturas, registros y alertas, consultar miembros del equipo, generar reportes y exportar registros.\n• Administrador: Incluye los permisos de Analista, más la capacidad de editar la configuración del depósito, gestionar miembros (invitar y eliminar usuarios) y administrar notificaciones.\n• Propietario: Incluye todos los permisos anteriores y es el único con facultad para eliminar el depósito.';

  @override
  String get manual_agregar_titulo => '2. Cómo agregar un nuevo Depósito';

  @override
  String get manual_agregar_desc =>
      'Cualquier usuario puede registrar un nuevo depósito de agua:\n1. Ve a la sección Depósitos y presiona el botón de agregar (+).\n2. Datos Generales: Ingresa el nombre y la ubicación del depósito.\n3. Sensores: Configura los sensores instalados (Nivel, pH, Turbidez).\n4. Rangos de Alerta: Establece los límites mínimos y máximos para recibir alertas cuando los valores salgan de los parámetros de seguridad.';

  @override
  String get manual_invitaciones_titulo =>
      '3. Gestión de Miembros e Invitaciones';

  @override
  String get manual_invitaciones_desc =>
      'Para colaborar en la supervisión de depósitos:\n• Enviar Invitación: El Propietario o Administrador ingresa el correo del usuario y le asigna un rol (Administrador o Analista).\n• Responder Invitación: El usuario invitado recibe la notificación en la app donde puede aceptar o rechazar la solicitud.\n• Gestión de Equipo: Administradores y Propietarios pueden modificar roles o eliminar miembros desde la sección de Miembros.';

  @override
  String get manual_monitoreo_titulo => '4. Monitoreo, Alertas y Reportes';

  @override
  String get manual_monitoreo_desc =>
      'Supervisión integral de la calidad del agua:\n• Lecturas y Registros: Consulta el estado en tiempo real y el historial de nivel, pH y turbidez.\n• Alertas: Recibe y gestiona notificaciones cuando una medida exceda los rangos configurados.\n• Reportes: Genera reportes de estado y exporta registros para análisis o auditoría.';

  @override
  String get contacto_titulo => 'Contacto';

  @override
  String get contacto_formulario => 'Formulario de Contacto';

  @override
  String get contacto_asunto => 'Asunto';

  @override
  String get contacto_mensaje => 'Mensaje';

  @override
  String get contacto_enviar => 'Enviar Mensaje';

  @override
  String get reporte_periodo => 'Periodo del reporte';

  @override
  String get reporte_filtro_dia => 'Día';

  @override
  String get reporte_filtro_semana => 'Semana';

  @override
  String get reporte_filtro_mes => 'Mes';

  @override
  String get reporte_seleccionar_fecha => 'Seleccionar fecha';

  @override
  String get reporte_abrir_calendario => 'Toque para abrir calendario';

  @override
  String get reporte_metricas => 'Métricas y Visualización';

  @override
  String get reporte_estadisticas => 'Estadísticas promedio';

  @override
  String get reporte_tendencias => 'Visualización de tendencias';

  @override
  String get reporte_cumplimiento => 'Porcentaje de Cumplimiento';

  @override
  String get reporte_grafico_cumplimiento => 'Gráfico de barras de progreso';

  @override
  String get reporte_estabilidad => 'Estabilidad';

  @override
  String get reporte_grafico_medidor => 'Gráfico de Medidor (Gauge)';

  @override
  String get reporte_total_alertas => 'Total de Alertas';

  @override
  String get reporte_resumen_numerico => 'Resumen numérico';

  @override
  String get reporte_eventos_criticos => 'Eventos Críticos';

  @override
  String get reporte_tabla_logs => 'Tabla detallada de registros';

  @override
  String get reporte_generar_pdf => 'Generar PDF';

  @override
  String get reporte_exportar_csv => 'Exportar CSV';

  @override
  String get cantidad_eventos_criticos => 'Cantidad de eventos críticos';

  @override
  String get reporte_nota_tema =>
      'El color de las gráficas se adaptarán al tema seleccionado dentro del PDF.';

  @override
  String get reporte_nota_eventos_criticos =>
      'Define el número máximo de registros de alertas que se incluirán en la tabla del reporte PDF.';

  @override
  String get alertas_filtro_todos => 'Todos';

  @override
  String get alertas_filtro_invitaciones => 'Equipo';

  @override
  String get alertas_filtro_nivel => 'Nivel';

  @override
  String get alertas_filtro_ph => 'pH';

  @override
  String get alertas_filtro_turbidez => 'Turbidez';

  @override
  String get alertas_sin_notificaciones => 'Sin notificaciones';

  @override
  String get alertas_filtro_alertas => 'Alertas';

  @override
  String get alertas_marcar_leidas => 'Marcar todas como leídas';

  @override
  String get alertas_eliminar_todas => 'Eliminar todas';

  @override
  String get alertas_invitacion_titulo => 'Invitación a depósito';

  @override
  String alertas_invitacion_descripcion(Object name, Object role) {
    return 'Has sido invitado a colaborar en el depósito $name como $role.';
  }

  @override
  String alertas_rol_asignado(Object role) {
    return 'Rol asignado: $role';
  }

  @override
  String get miembros_filtro_invitaciones => 'Invitaciones';

  @override
  String get miembros_ingresar_correo => 'Ingresa el correo y asigna rol';

  @override
  String get miembros_rol_admin => 'Administrador';

  @override
  String get miembros_rol_propietario => 'Propietario';

  @override
  String get miembros_rol_analista => 'Analista';

  @override
  String get umbrales_medidas_deposito => 'Medidas del depósito';

  @override
  String get umbrales_medidas_desc =>
      'Valores necesarios para calcular el nivel del depósito.';

  @override
  String get umbrales_capacidad => 'Capacidad del depósito';

  @override
  String get umbrales_altura => 'Altura del depósito';

  @override
  String get umbrales_espacio_sensor => 'Espacio entre sensor y depósito lleno';

  @override
  String get umbrales_espacio_sensor_desc =>
      'Distancia entre el sensor de nivel instalado y el punto máximo de llenado (100%) del depósito.';

  @override
  String get umbrales_desc =>
      'Define los límites seguros para tu agua. Recibirás una alerta si el nivel baja o sube demasiado, si el pH sale del rango seguro (acidez o alcalinidad) o si la turbidez (suciedad o partículas suspendidas) supera el valor límite.';

  @override
  String get umbrales_nivel_permitido => 'Nivel permitido';

  @override
  String get umbrales_ph_optimo => 'pH óptimo';

  @override
  String get umbrales_turbidez_maxima => 'Turbidez máxima';

  @override
  String get deposito_sensores_instalados => 'Sensores instalados';

  @override
  String get deposito_sensores_desc =>
      'Selecciona los sensores que tiene tu kit. Solo recibirás las mediciones y notificaciones de los sensores activos.';

  @override
  String get deposito_sensor_nivel_nombre => 'Sensor de nivel';

  @override
  String get deposito_sensor_turbidez_nombre => 'Sensor de turbidez';

  @override
  String get deposito_sensor_ph_nombre => 'Sensor de pH';

  @override
  String get deposito_sensor_nivel_desc => 'Sensor HC-SR04';

  @override
  String get deposito_sensor_turbidez_desc => 'Sensor TS300B';

  @override
  String get deposito_sensor_ph_desc => 'Sensor PH-4502C';

  @override
  String get snackbar_invitacion_aceptada => 'Invitación aceptada exitosamente';

  @override
  String get snackbar_invitacion_rechazada => 'Invitación rechazada';

  @override
  String get snackbar_abandonar_deposito => 'Abandonó con éxito el depósito';

  @override
  String get snackbar_deposito_creado => 'Depósito creado exitosamente';

  @override
  String get snackbar_deposito_actualizado =>
      'Depósito actualizado exitosamente';

  @override
  String get snackbar_deposito_eliminado => 'Depósito eliminado exitosamente';

  @override
  String get snackbar_alertas_eliminadas =>
      'Se eliminaron todas las notificaciones';

  @override
  String get snackbar_miembro_eliminado => 'Se eliminó el miembro exitosamente';

  @override
  String get snackbar_contrasena_restablecida =>
      'Contraseña restablecida exitosamente';

  @override
  String get snackbar_usuario_registrado => 'Usuario registrado exitosamente';

  @override
  String get snackbar_inicio_sesion_exitoso => 'Inicio de sesión exitoso';

  @override
  String get snackbar_error_correo =>
      'Error: No se pudo abrir la aplicación de correo';

  @override
  String get snackbar_csv_exportando => 'Exportando datos, por favor espera...';

  @override
  String get snackbar_usuario_eliminado => 'Usuario eliminado exitosamente';

  @override
  String snackbar_csv_error(String message) {
    return 'Error: $message';
  }

  @override
  String get snackbar_csv_sin_datos =>
      'Error: No hay datos disponibles para el rango y sensores seleccionados.';

  @override
  String get snackbar_perfil_actualizado => 'Perfil actualizado';

  @override
  String get snackbar_miembro_invitado_exitoso =>
      'Miembro invitado exitosamente';

  @override
  String get deposito_info_kit => 'Información del kit';

  @override
  String get deposito_buscar_dispositivo => 'Buscar dispositivo cercano';

  @override
  String get deposito_kit_seleccionado => 'Kit vinculado';

  @override
  String get deposito_cambiar_dispositivo => 'Cambiar';

  @override
  String get deposito_ingreso_manual_mac => 'Escribir dirección MAC';

  @override
  String get deposito_ocultar_manual_mac => 'Ocultar campo MAC';

  @override
  String get deposito_manual_mac_desc =>
      'Si tu kit no aparece en la búsqueda, puedes escribir su dirección MAC manualmente. Es un código único impreso en el dispositivo.';

  @override
  String get deposito_ip_label => 'Dirección MAC';

  @override
  String get deposito_ip_hint => 'Ej. A4:CF:12:89:B0:12';

  @override
  String get deposito_ingresa_nombre =>
      'Nombre para identificar tu depósito de agua.';

  @override
  String get deposito_nombre_hint => 'Ej. Tinaco Principal';

  @override
  String get detalles_tab_registros => 'Registros';

  @override
  String get detalles_tab_reportes => 'Reportes';

  @override
  String get detalles_historial => 'Historial';

  @override
  String get detalles_capacidad => 'Capacidad';

  @override
  String get detalles_valor_actual => 'Valor actual';

  @override
  String get detalles_diario => 'Día';

  @override
  String get detalles_semanal => 'Semana';

  @override
  String get detalles_mensual => 'Mes';

  @override
  String get validar_campo_requerido => 'Campo requerido';

  @override
  String get validar_numero_invalido => 'Número inválido';

  @override
  String get validar_correo_invalido => 'Correo inválido';

  @override
  String get validar_contrasena_invalida =>
      'Contraseña no cumple los requisitos';

  @override
  String get validar_mac_invalida => 'Dirección MAC inválida';

  @override
  String acerca_version(String version, String build) {
    return 'Versión $version (Build $build)';
  }

  @override
  String get acerca_proposito_titulo => 'Propósito';

  @override
  String get acerca_proposito_desc =>
      'AquaSteward es un sistema diseñado para el monitoreo del nivel y calidad del agua en tiempo real utilizando Internet de las Cosas, promoviendo una gestión eficiente y responsable de los recursos hídricos.';

  @override
  String get acerca_creditos_titulo => 'Créditos y Desarrollo';

  @override
  String get acerca_creditos_desarrollado_por => 'Desarrollado por:';

  @override
  String get acerca_creditos_institucion => 'Institución:';

  @override
  String get acerca_creditos_universidad => 'Universidad Linda Vista';

  @override
  String get acerca_creditos_facultad => 'Facultad:';

  @override
  String get acerca_creditos_facultad_nombre =>
      'Ingeniería en Desarrollo de Software';

  @override
  String get acerca_software_titulo => 'Licencias';

  @override
  String get acerca_software_licencias => 'Licencias de Código Abierto';

  @override
  String get acerca_privacidad_titulo => 'Política de Privacidad';

  @override
  String get acerca_privacidad_subtitulo =>
      'Información sobre el manejo y protección de datos';

  @override
  String get privacidad_introduccion =>
      'Este aviso de privacidad establece el compromiso de AquaSteward con la protección de la información, explicando de manera transparente cómo se manejan, guardan y cuidan los datos personales en la plataforma.';

  @override
  String get privacidad_sec1_titulo => '1. ¿Qué información se recopila?';

  @override
  String get privacidad_sec1_desc =>
      'Para proporcionar las funciones de monitoreo y gestión de agua, la aplicación recopila la siguiente información proporcionada por el usuario al registrarse y configurar el sistema:\n• Datos de Cuenta: Nombre completo, correo electrónico y contraseña cifrada de forma segura.\n• Datos de Depósitos y Dispositivos IoT: Nombres de depósitos, dimensiones físicas, límites de alertas y el identificador o dirección MAC del kit con los sensores.\n• Lecturas de Calidad de Agua: Mediciones periódicas de nivel de agua, pH y turbidez.\n• Datos de Equipo: Direcciones de correo e invitaciones para colaborar con otros miembros bajo roles específicos (propietario, administrador o analista).';

  @override
  String get privacidad_sec2_titulo => '2. ¿Cómo se utiliza la información?';

  @override
  String get privacidad_sec2_desc =>
      'La información obtenida se emplea exclusivamente para el funcionamiento interno de la plataforma, específicamente para:\n• Mostrar el estado de los depósitos de agua, tanto en tiempo real como en sus registros históricos.\n• Emitir notificaciones de alerta ante variaciones críticas en el nivel, pH o turbidez.\n• Gestionar los permisos de acceso y control de los miembros del equipo de trabajo.\n• Permitir la generación de reportes detallados en formatos PDF y exportaciones CSV.';

  @override
  String get privacidad_sec3_titulo =>
      '3. Compartición de Datos y Prácticas de Privacidad';

  @override
  String get privacidad_sec3_desc =>
      'AquaSteward no vende, alquila ni comparte los datos personales con empresas de análisis, redes publicitarias u otros terceros para fines comerciales.\n\nPara garantizar esta privacidad, la plataforma establece las siguientes restricciones operativas:\n• No utiliza cookies de seguimiento ni herramientas para rastrear el comportamiento del usuario fuera de la aplicación.\n• No recopila datos de ubicación GPS precisa en tiempo real bajo ninguna circunstancia.\n• No emplea tecnologías de Inteligencia Artificial (IA) orientadas a la elaboración de perfiles.\n\nLa única integración externa de la aplicación es con Firebase Cloud Messaging (Google). Esta conexión técnica es estrictamente necesaria y se utiliza exclusivamente para enviar notificaciones push en tiempo real al dispositivo, ya sea cuando los parámetros de agua superen los límites configurados o cuando existan actualizaciones en un depósito compartido.';

  @override
  String get privacidad_firebase_link =>
      'Política de Privacidad de Firebase (Google)';

  @override
  String get privacidad_sec4_titulo =>
      '4. Retención de Datos y Derechos del Usuario';

  @override
  String get privacidad_sec4_desc =>
      'Los datos personales se conservan únicamente mientras la cuenta del usuario permanezca activa. El titular de la información tiene control total sobre sus datos y cuenta con los siguientes derechos:\n• Acceso y Actualización: Es posible consultar o actualizar la información del perfil y de los depósitos directamente desde la configuración de la aplicación.\n• Eliminación: El usuario puede eliminar su cuenta de manera directa desde la aplicación, lo cual elimina de forma definitiva todos sus datos asociados del sistema.';

  @override
  String get privacidad_sec5_titulo => '5. Seguridad de la Información';

  @override
  String get privacidad_sec5_desc =>
      'Se implementan rigurosas medidas de seguridad técnicas para proteger los datos contra accesos no autorizados. Esto incluye el almacenamiento cifrado de contraseñas mediante algoritmos hash seguros (bcrypt) y comunicación cifrada en tránsito mediante protocolos seguros (HTTPS, WebSockets).';

  @override
  String get privacidad_sec6_titulo => '6. Publicidad';

  @override
  String get privacidad_sec6_desc =>
      'AquaSteward está diseñada para ser una herramienta limpia y funcional; por lo tanto, no cuenta con anuncios publicitarios de ningún tipo.';

  @override
  String get privacidad_sec7_titulo => '7. Cambios a esta política';

  @override
  String get privacidad_sec7_desc =>
      'Esta Política de Privacidad puede actualizarse o modificarse según sea necesario. Cualquier modificación significativa será notificada dentro de la aplicación y el texto actualizado se reflejará en esta misma sección.';

  @override
  String get privacidad_sec8_titulo => '8. Contacto';

  @override
  String get privacidad_sec8_desc =>
      'Para cualquier duda sobre esta Política de Privacidad o el tratamiento de los datos, el contacto es: jonathan.juarez@ulv.edu.mx';

  @override
  String get tiempo_ahora => 'Ahora';

  @override
  String tiempo_hace_minutos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hace $count minutos',
      one: 'Hace 1 minuto',
    );
    return '$_temp0';
  }

  @override
  String tiempo_hace_horas(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hace $count horas',
      one: 'Hace 1 hora',
    );
    return '$_temp0';
  }

  @override
  String tiempo_hace_dias(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hace $count días',
      one: 'Hace 1 día',
    );
    return '$_temp0';
  }

  @override
  String tiempo_hace_semanas(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hace $count semanas',
      one: 'Hace 1 semana',
    );
    return '$_temp0';
  }

  @override
  String tiempo_hace_meses(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hace $count meses',
      one: 'Hace 1 mes',
    );
    return '$_temp0';
  }

  @override
  String get csv_dialogo_titulo => 'Exportar CSV';

  @override
  String get csv_seleccionar_sensores => 'Selecciona los sensores a exportar:';

  @override
  String get csv_rango_temporal => 'Rango temporal:';

  @override
  String get csv_rango_dia => 'Hoy';

  @override
  String get csv_rango_semana => 'Semana actual';

  @override
  String get csv_rango_mes => 'Mes actual';

  @override
  String get csv_todos => 'Todos los sensores';

  @override
  String get estado_error_lectura => 'Error de lectura';

  @override
  String get estado_muy_acido => 'Muy ácido';

  @override
  String get estado_acido => 'Ácido';

  @override
  String get estado_optimo => 'Óptimo';

  @override
  String get estado_alcalino => 'Alcalino';

  @override
  String get estado_muy_alcalino => 'Muy alcalino';

  @override
  String get estado_ideal => 'Ideal';

  @override
  String get estado_aceptable => 'Aceptable';

  @override
  String get estado_turbio => 'Turbio';

  @override
  String get estado_muy_turbio => 'Muy turbio';

  @override
  String get pantalla_detalles_titulo => 'Detalle del depósito';

  @override
  String get ubicacion_deposito => 'Ubicación del depósito';

  @override
  String get ubicacion_no_disponible => 'Ubicación no disponible';

  @override
  String get permiso_ubicacion_titulo => 'Permiso de ubicación';

  @override
  String get permiso_ubicacion_contenido =>
      'Para mostrar tu posición respecto al depósito en el mapa, habilita la ubicación en la configuración.';

  @override
  String get deposito_ubicacion_desc =>
      'Guarda las coordenadas geográficas del depósito para visualizarlo en el mapa.';

  @override
  String get ubicacion_configurada => 'Coordenadas guardadas';

  @override
  String get deposito_sin_ubicacion => 'Sin ubicación establecida';

  @override
  String get ubicacion_obtener => 'Obtener mi ubicación';

  @override
  String get ubicacion_actualizar => 'Actualizar';

  @override
  String get ubicacion_obtenida_exito => 'Ubicación obtenida con éxito';

  @override
  String get ubicacion_error_obtener =>
      'No se pudo obtener la ubicación actual';

  @override
  String get comun_anterior => 'Anterior';

  @override
  String get comun_siguiente => 'Siguiente';

  @override
  String get comun_volver => 'Volver';

  @override
  String get auth_hero_titulo =>
      'Monitoreo inteligente del agua en tiempo real';

  @override
  String get eliminar_cuenta_subtitulo =>
      '¿Qué perderás al eliminar tu cuenta?';

  @override
  String get eliminar_cuenta_perdida_1 =>
      'Todos tus depósitos registrados y configuraciones de sensores.';

  @override
  String get eliminar_cuenta_perdida_2 =>
      'El historial completo de lecturas, gráficas y reportes.';

  @override
  String get eliminar_cuenta_perdida_3 =>
      'Tus alertas, notificaciones y membresías en equipos.';

  @override
  String get eliminar_cuenta_perdida_4 =>
      'El acceso a tu cuenta de forma permanente e irreversible.';

  @override
  String get password_debil => 'Débil';

  @override
  String get password_media => 'Media';

  @override
  String get password_fuerte => 'Fuerte';

  @override
  String get deposito_paso_identidad => 'Identidad';

  @override
  String get deposito_paso_medidas => 'Medidas';

  @override
  String get deposito_paso_umbrales => 'Umbrales';

  @override
  String get comun_exportar => 'Exportar';

  @override
  String get comun_generar => 'Generar';

  @override
  String get csv_nota_desc =>
      'Descarga el historial de lecturas en formato CSV.';

  @override
  String get pdf_nota_desc => 'Configura y genera un reporte en PDF.';

  @override
  String get miembros_agregar_titulo => 'Agregar miembro';

  @override
  String get alertas_desc =>
      'Toca una alerta para editarla o agrega hasta 4 por sensor.';

  @override
  String alertas_editar_titulo(Object sensor) {
    return 'Editar alerta de $sensor';
  }

  @override
  String alertas_nueva_titulo(Object sensor) {
    return 'Nueva alerta de $sensor';
  }

  @override
  String get alertas_eliminar => 'Eliminar alerta';
}
