import 'package:aqua_steward/core/error/result_handler.dart';
import 'package:aqua_steward/core/router/app_router.dart';
import 'package:aqua_steward/core/theme/app_border.dart';
import 'package:aqua_steward/core/theme/app_color.dart';
import 'package:aqua_steward/core/theme/app_icon.dart';
import 'package:aqua_steward/core/theme/app_padding.dart';
import 'package:aqua_steward/core/theme/app_sizedbox.dart';
import 'package:aqua_steward/core/utils/app_validators.dart';
import 'package:aqua_steward/core/extensions/to_clean_string.dart';
import 'package:aqua_steward/core/widgets/button_format.dart';
import 'package:aqua_steward/core/widgets/filter_chip_format.dart';
import 'package:aqua_steward/core/widgets/container_formart.dart';
import 'package:aqua_steward/core/widgets/container_list_tile.dart';
import 'package:aqua_steward/core/widgets/icon_format.dart';
import 'package:aqua_steward/features/deposit/presentation/widgets/value_dialog.dart';
import 'package:aqua_steward/core/widgets/scaffold_main.dart';
import 'package:aqua_steward/core/widgets/snack_bar_format.dart';
import 'package:aqua_steward/core/widgets/text_field_format.dart';
import 'package:aqua_steward/core/widgets/text_format.dart';
import 'package:aqua_steward/core/extensions/l10n_extensions.dart';
import 'package:aqua_steward/features/auth/presentation/providers/auth_provider.dart';
import 'package:aqua_steward/features/deposit/domain/entities/deposit.dart';
import 'package:aqua_steward/features/deposit/domain/entities/sensor.dart';
import 'package:aqua_steward/features/deposit/presentation/providers/deposit_provider.dart';
import 'package:aqua_steward/features/reading/presentation/widgets/map_deposit.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:aqua_steward/core/utils/permission_service.dart';
import 'package:geolocator/geolocator.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DepositScreen extends StatefulWidget {
  final Deposit? deposit;
  const DepositScreen({super.key, this.deposit});

  @override
  State<DepositScreen> createState() => _DepositScreenState();
}

class _DepositScreenState extends State<DepositScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _ipController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final MapController _mapController = MapController();
  bool _showManualMac = false;
  double? _latitude;
  double? _longitude;
  bool _isGettingLocation = false;
  int _currentStep = 0;

  // Estado de los sensores: [nivel, pH, turbidez].
  late List<bool> _switchValues;
  final List<Widget> _sensorIcons = [
    AppIcon.waterDrop,
    AppIcon.scienceRounded,
    AppIcon.water,
  ];

  // Dimensiones del depósito.
  late double _depositCapacity;
  late double _depositHeight;
  late double _fillGap;

  // Reglas de alerta por sensor (2 predeterminadas, hasta 4).
  late Map<String, List<AlertRule>> _alertRules;

  List<AlertRule> _normalizeRules(List<AlertRule> rules) {
    final seen = <double>{};
    final cleaned = <AlertRule>[];
    for (final r in rules) {
      final rounded = double.parse(r.value.toCleanString());
      if (seen.add(rounded))
        cleaned.add(AlertRule(condition: r.condition, value: rounded));
    }
    cleaned.sort((a, b) => a.value.compareTo(b.value));
    return cleaned;
  }

  List<AlertRule> _initRules(Sensor? sensor, List<AlertRule> defaults) {
    if (sensor?.alertRules != null && sensor!.alertRules!.isNotEmpty) {
      return _normalizeRules(sensor.alertRules!);
    }
    if (sensor != null) {
      final derived = <AlertRule>[
        if (sensor.minValue != null)
          AlertRule(condition: "lte", value: sensor.minValue!),
        if (sensor.maxValue != null)
          AlertRule(condition: "gte", value: sensor.maxValue!),
      ];
      if (derived.isNotEmpty) return _normalizeRules(derived);
    }
    return _normalizeRules(defaults);
  }

  @override
  void initState() {
    super.initState();
    final deposit = widget.deposit;

    if (deposit != null) {
      // Modo edición: carga los valores existentes del depósito.
      _ipController.text = deposit.ip ?? "";
      _nameController.text = deposit.name ?? "";

      final levelSensor = deposit.sensorOfType(SensorTypes.level);
      final phSensor = deposit.sensorOfType(SensorTypes.ph);
      final turbiditySensor = deposit.sensorOfType(SensorTypes.turbidity);

      if (levelSensor != null || phSensor != null || turbiditySensor != null) {
        _switchValues = [
          levelSensor?.state == true,
          phSensor?.state == true,
          turbiditySensor?.state == true,
        ];
      } else {
        _switchValues = [true, false, false];
      }

      _depositCapacity = deposit.capacity ?? 100;
      _depositHeight = deposit.installation_height ?? 50;
      _fillGap = deposit.fill_gap ?? 10;
      _latitude = deposit.latitude;
      _longitude = deposit.longitude;

      // Carga las alertas existentes o deriva desde los límites guardados.
      _alertRules = {
        SensorTypes.level: _initRules(levelSensor, const [
          AlertRule(condition: "eq", value: 10),
          AlertRule(condition: "eq", value: 90),
        ]),
        SensorTypes.ph: _initRules(phSensor, const [
          AlertRule(condition: "eq", value: 6.5),
          AlertRule(condition: "eq", value: 8.5),
        ]),
        SensorTypes.turbidity: _initRules(turbiditySensor, const [
          AlertRule(condition: "eq", value: 5),
          AlertRule(condition: "eq", value: 100),
        ]),
      };
    } else {
      // Modo creación: 2 alertas predeterminadas por sensor.
      _switchValues = [true, false, false];
      _depositCapacity = 100;
      _depositHeight = 50;
      _fillGap = 10;
      _alertRules = {
        SensorTypes.level: [
          const AlertRule(condition: "eq", value: 10),
          const AlertRule(condition: "eq", value: 90),
        ],
        SensorTypes.ph: [
          const AlertRule(condition: "eq", value: 6.5),
          const AlertRule(condition: "eq", value: 8.5),
        ],
        SensorTypes.turbidity: [
          const AlertRule(condition: "eq", value: 5),
          const AlertRule(condition: "eq", value: 100),
        ],
      };
    }
  }

  @override
  void dispose() {
    _ipController.dispose();
    _nameController.dispose();
    _mapController.dispose();
    super.dispose();
  }

  Sensor _buildSensor(
    String type,
    bool active,
    String unit,
    double fallbackMax, {
    bool includeMin = true,
  }) {
    final rules = _alertRules[type] ?? [];
    final ltes = rules.where((r) => r.condition == "lte").map((r) => r.value);
    final gtes = rules.where((r) => r.condition == "gte").map((r) => r.value);
    return Sensor(
      type: type,
      state: active,
      unit: unit,
      minValue: includeMin && ltes.isNotEmpty
          ? ltes.reduce((a, b) => a < b ? a : b)
          : null,
      maxValue: gtes.isNotEmpty
          ? gtes.reduce((a, b) => a > b ? a : b)
          : fallbackMax,
      alertRules: rules,
    );
  }

  // Construye la lista de sensores con sus estados y alertas actualizadas.
  List<Sensor> _buildSensors() => [
    _buildSensor(SensorTypes.level, _switchValues[0], "L", 100),
    _buildSensor(SensorTypes.ph, _switchValues[1], "pH", 14),
    _buildSensor(
      SensorTypes.turbidity,
      _switchValues[2],
      "NTU",
      3000,
      includeMin: false,
    ),
  ];

  Future<void> _getCurrentLocation() async {
    setState(() => _isGettingLocation = true);
    try {
      final hasPermission = await PermissionService.requestLocationPermission(
        context,
      );
      if (hasPermission) {
        final position = await Geolocator.getCurrentPosition(
          locationSettings: const LocationSettings(
            accuracy: LocationAccuracy.high,
          ),
        );
        setState(() {
          _latitude = position.latitude;
          _longitude = position.longitude;
        });
        if (mounted) {
          SnackBarFormat(
            context: context,
            message: context.l10n.ubicacion_obtenida_exito,
          );
        }
      }
    } catch (_) {
      if (mounted) {
        SnackBarFormat(
          context: context,
          message: context.l10n.ubicacion_error_obtener,
        );
      }
    } finally {
      if (mounted) setState(() => _isGettingLocation = false);
    }
  }

  // Procesa la información completa y delega la creación o actualización al proveedor.
  void _saveDeposit() async {
    final authProvider = context.read<AuthProvider>();
    final currentUser = authProvider.currentUser;

    final macError = AppValidators.validateMac(context, _ipController.text);
    if (macError != null) {
      setState(() {
        _showManualMac = true;
        if (widget.deposit == null) _currentStep = 0;
      });
      SnackBarFormat(context: context, message: macError, isError: true).show();
      return;
    }

    final String? depositId = widget.deposit?.id;
    final bool isEditing = depositId != null && depositId.isNotEmpty;

    final Deposit deposit = Deposit(
      id: depositId,
      name: _nameController.text,
      ip: _ipController.text,
      capacity: _depositCapacity,
      installation_height: _depositHeight,
      fill_gap: _fillGap,
      latitude: _latitude,
      longitude: _longitude,
      owner_id: currentUser?.id ?? "",
      sensors: _buildSensors(),
    );

    final Result<void> result;
    if (isEditing) {
      result = await context.read<DepositProvider>().updateDeposit(
        depositId: depositId,
        deposit: deposit,
      );
    } else {
      result = await context.read<DepositProvider>().createDeposit(
        deposit: deposit,
      );
    }

    if (!mounted) return;

    if (context.processResult(
      result,
      successMessage: isEditing
          ? context.l10n.snackbar_deposito_actualizado
          : context.l10n.snackbar_deposito_creado,
    )) {
      Navigator.pushNamedAndRemoveUntil(
        context,
        AppRouter.mainNavigation,
        (route) => false,
        arguments: {"args": _switchValues},
      );
    }
  }

  bool _validateStep1() {
    final isFormValid = _formKey.currentState?.validate() ?? false;
    final macError = AppValidators.validateMac(context, _ipController.text);
    if (macError != null) {
      setState(() => _showManualMac = true);
      SnackBarFormat(context: context, message: macError, isError: true).show();
      return false;
    }
    return isFormValid;
  }

  @override
  Widget build(BuildContext context) {
    final isCreating = widget.deposit == null;
    final isLoading = context.watch<DepositProvider>().isLoading;

    return ScaffoldMain(
      formKey: _formKey,
      titleAppBar: context.l10n.comun_deposito,
      children: [
        if (isCreating) ...[
          _StepProgressHeader(currentStep: _currentStep, totalSteps: 3),
          AppSizedBox.height12,
          if (_currentStep == 0) _buildStep1Kit(context),
          if (_currentStep == 1) _buildStep2SensorsAndDimensions(context),
          if (_currentStep == 2) _buildStep3LocationAndThresholds(context),
          AppSizedBox.height12,
          Row(
            children: [
              if (_currentStep > 0) ...[
                Expanded(
                  child: OutlinedButton(
                    onPressed: isLoading
                        ? null
                        : () => setState(() => _currentStep--),
                    child: Text(context.l10n.comun_anterior),
                  ),
                ),
                AppSizedBox.width8,
              ],
              Expanded(
                child: _currentStep < 2
                    ? ElevatedButton(
                        onPressed: () {
                          if (_currentStep == 0 && !_validateStep1()) return;
                          setState(() => _currentStep++);
                        },
                        child: Text(context.l10n.comun_siguiente),
                      )
                    : ButtonFormat(
                        padding: EdgeInsets.zero,
                        formKey: _formKey,
                        label: context.l10n.comun_confirmar,
                        onConfirm: _saveDeposit,
                        isLoading: isLoading,
                      ),
              ),
            ],
          ),
        ] else ...[
          _buildStep1Kit(context),
          AppSizedBox.height12,
          _buildStep2SensorsAndDimensions(context),
          AppSizedBox.height12,
          _buildStep3LocationAndThresholds(context),
          AppSizedBox.height12,
          ButtonFormat(
            formKey: _formKey,
            label: context.l10n.comun_confirmar,
            onConfirm: _saveDeposit,
            isLoading: isLoading,
          ),
        ],
      ],
    );
  }

  Widget _buildStep1Kit(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Información del Kit
        TextFormat(
          text: context.l10n.deposito_info_kit,
          context: context,
          type: "subtitle",
        ),
        ContainerFormat(
          children: [
            Padding(
              padding: AppPadding.all8,
              child: Column(
                children: [
                  // Si ya se vinculó o tiene una MAC seleccionada
                  if (_ipController.text.isNotEmpty) ...[
                    ContainerListTile(
                      icon: AppIcon.sensors,
                      title: context.l10n.deposito_kit_seleccionado,
                      subtitle: "MAC: ${_ipController.text}",
                      trailing: ButtonFormat(
                        type: "text",
                        label: context.l10n.deposito_cambiar_dispositivo,
                        onConfirm: () async {
                          final result = await Navigator.pushNamed(
                            context,
                            AppRouter.nearbyDevices,
                          );

                          if (result != null &&
                              result is String &&
                              context.mounted) {
                            setState(() {
                              _ipController.text = result;
                            });
                          }
                        },
                      ),
                    ),
                  ] else ...[
                    // Si no se ha vinculado un dispositivo, buscar uno cercano
                    ButtonFormat(
                      padding: EdgeInsets.zero,
                      icon: AppIcon.wifiFind(),
                      label: context.l10n.deposito_buscar_dispositivo,
                      onConfirm: () async {
                        final result = await Navigator.pushNamed(
                          context,
                          AppRouter.nearbyDevices,
                        );

                        if (result != null &&
                            result is String &&
                            context.mounted) {
                          setState(() {
                            _ipController.text = result;
                          });
                        }
                      },
                    ),
                  ],

                  // En caso de no encontrar el dispositivo, se puede ingresar manualmente
                  AppSizedBox.height12,
                  TextFormat(
                    text: context.l10n.deposito_manual_mac_desc,
                    context: context,
                    alignCenter: true,
                    type: "bodySecondary",
                  ),
                  ButtonFormat(
                    type: "text",
                    label: _showManualMac
                        ? context.l10n.deposito_ocultar_manual_mac
                        : context.l10n.deposito_ingreso_manual_mac,
                    onConfirm: () {
                      setState(() {
                        _showManualMac = !_showManualMac;
                      });
                    },
                  ),

                  if (_showManualMac) ...[
                    TextFieldFormat(
                      labelText: context.l10n.deposito_ip_label,
                      hintText: context.l10n.deposito_ip_hint,
                      icon: AppIcon.sensors,
                      keyboardType: TextInputType.text,
                      controller: _ipController,
                      maxLength: 17,
                      validator: (val) =>
                          AppValidators.validateMac(context, val),
                    ),
                  ],

                  AppSizedBox.height12,
                  TextFormat(
                    text: context.l10n.deposito_ingresa_nombre,
                    context: context,
                    alignCenter: true,
                    type: "bodySecondary",
                  ),
                  TextFieldFormat(
                    labelText: context.l10n.comun_deposito,
                    hintText: context.l10n.deposito_nombre_hint,
                    icon: AppIcon.waterDamageOutlined,
                    controller: _nameController,
                    maxLength: 20,
                    validator: (val) =>
                        AppValidators.validateRequired(context, val),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStep2SensorsAndDimensions(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Sensores Instalados
        TextFormat(
          text: context.l10n.deposito_sensores_instalados,
          context: context,
          type: "subtitle",
        ),
        TextFormat(
          text: context.l10n.deposito_sensores_desc,
          context: context,
          alignCenter: true,
          type: "bodySecondary",
        ),
        AppSizedBox.height12,
        ContainerFormat(
          children: [
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: List.generate(3, (index) {
                  final isSelected = _switchValues[index];
                  final titles = [
                    context.l10n.deposito_sensor_nivel_nombre,
                    context.l10n.deposito_sensor_ph_nombre,
                    context.l10n.deposito_sensor_turbidez_nombre,
                  ];
                  return Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 2),
                      child: InkWell(
                        onTap: () {
                          setState(
                            () => _switchValues[index] = !_switchValues[index],
                          );
                        },
                        borderRadius: AppBorder.all8,
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: AppPadding.all8,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? Colors.transparent
                                : Theme.of(
                                    context,
                                  ).colorScheme.onSurface.withOpacity(0.05),
                            border: Border.all(
                              color: isSelected
                                  ? Colors.transparent
                                  : Theme.of(
                                      context,
                                    ).colorScheme.onSurface.withOpacity(0.1),
                              width: 0.5,
                            ),
                            borderRadius: AppBorder.all8,
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Opacity(
                                opacity: isSelected ? 1.0 : 0.4,
                                child: _sensorIcons[index],
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 6,
                                ),
                                child: TextFormat(
                                  text: titles[index],
                                  context: context,
                                  type: isSelected ? "body" : "bodySecondary",
                                  alignCenter: true,
                                ),
                              ),
                              isSelected
                                  ? AppIcon.checkCircle
                                  : AppIcon.addCircleOutline(context: context),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ],
        ),

        // Dimensiones del Depósito si está activo el sensor de nivel
        if (_switchValues[0]) ...[
          TextFormat(
            text: context.l10n.umbrales_medidas_deposito,
            context: context,
            type: "subtitle",
          ),
          TextFormat(
            text: context.l10n.umbrales_medidas_desc,
            context: context,
            alignCenter: true,
            type: "bodySecondary",
          ),
          AppSizedBox.height12,
          ContainerListTile(
            title: context.l10n.umbrales_capacidad,
            subtitle: "${_depositCapacity.toInt()} L",
            subsubtitle: context.l10n.comun_rango("100000", "0", "L"),
            icon: AppIcon.deposit,
            onTap: () => ValueDialog.show(
              context: context,
              title: context.l10n.umbrales_capacidad,
              valueDefault: _depositCapacity,
              min: 0,
              max: 100000,
              unit: "L",
              onSaved: (val) => setState(() => _depositCapacity = val),
            ),
          ),
          AppSizedBox.height12,
          ContainerListTile(
            title: context.l10n.umbrales_altura,
            subtitle: "${_depositHeight.toInt()} CM",
            subsubtitle: context.l10n.comun_rango("1000", "0", "CM"),
            icon: AppIcon.heightOutlined,
            onTap: () => ValueDialog.show(
              context: context,
              title: context.l10n.umbrales_altura,
              valueDefault: _depositHeight,
              min: 0,
              max: 1000,
              unit: "CM",
              onSaved: (val) => setState(() => _depositHeight = val),
            ),
          ),
          AppSizedBox.height12,
          ContainerListTile(
            title: context.l10n.umbrales_espacio_sensor,
            subtitle: "${_fillGap.toInt()} CM",
            subsubtitle: context.l10n.comun_rango("100", "0", "CM"),
            icon: AppIcon.straightenOutlined,
            onTap: () => ValueDialog.show(
              context: context,
              title: context.l10n.umbrales_espacio_sensor,
              description: context.l10n.umbrales_espacio_sensor_desc,
              valueDefault: _fillGap,
              min: 0,
              max: 100,
              unit: "CM",
              illustration: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  "assets/images/espacioSensor.webp",
                  height: 150,
                  fit: BoxFit.cover,
                ),
              ),
              onSaved: (val) => setState(() => _fillGap = val),
            ),
          ),
        ],

        AppSizedBox.height12,
      ],
    );
  }

  Widget _buildStep3LocationAndThresholds(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Ubicación del depósito
        TextFormat(
          text: context.l10n.ubicacion_deposito,
          context: context,
          type: "subtitle",
        ),
        TextFormat(
          text: context.l10n.deposito_ubicacion_desc,
          context: context,
          alignCenter: true,
          type: "bodySecondary",
        ),
        AppSizedBox.height12,
        ContainerFormat(
          children: [
            if (_latitude != null && _longitude != null)
              SizedBox(
                height: 200,
                child: MapDeposit(
                  key: ValueKey('$_latitude,$_longitude'),
                  mapController: _mapController,
                  depositLocation: LatLng(_latitude!, _longitude!),
                  depositName: _nameController.text.trim().isEmpty
                      ? null
                      : _nameController.text.trim(),
                  interactive: true,
                  showUserLocation: false,
                ),
              )
            else
              Padding(
                padding: AppPadding.symmetric0_8,
                child: Row(
                  children: [
                    const IconFormat(icon: AppIcon.locationOnOutlined),
                    AppSizedBox.width8,
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextFormat(
                            text: context.l10n.ubicacion_no_disponible,
                            context: context,
                            type: "body",
                          ),
                          AppSizedBox.height8,
                          TextFormat(
                            text: context.l10n.deposito_sin_ubicacion,
                            context: context,
                            type: "bodySecondary",
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            AppSizedBox.height8,
            Align(
              alignment: Alignment.centerRight,
              child: ButtonFormat(
                type: "text",
                isLoading: _isGettingLocation,
                label: _latitude != null
                    ? context.l10n.ubicacion_actualizar
                    : context.l10n.ubicacion_obtener,
                onConfirm: _getCurrentLocation,
              ),
            ),
          ],
        ),

        // Alertas por sensor (2 predeterminadas, hasta 4) sin sliders redundantes
        if (_switchValues[0] || _switchValues[1] || _switchValues[2]) ...[
          TextFormat(
            text: context.l10n.comun_umbrales,
            context: context,
            type: "subtitle",
          ),
          TextFormat(
            text: context.l10n.alertas_desc,
            context: context,
            alignCenter: true,
            type: "bodySecondary",
          ),
          AppSizedBox.height12,
          _buildAlertsContainer(context),
        ],
      ],
    );
  }

  Widget _buildAlertsContainer(BuildContext context) {
    final configs = [
      (
        0,
        SensorTypes.level,
        context.l10n.sensor_nivel,
        "%",
        0.0,
        100.0,
        false,
        20.0,
      ),
      (1, SensorTypes.ph, context.l10n.sensor_ph, "pH", 0.0, 14.0, true, 6.5),
      (
        2,
        SensorTypes.turbidity,
        context.l10n.sensor_turbidez,
        "NTU",
        0.0,
        3000.0,
        false,
        3000.0,
      ),
    ];
    final activeConfigs = configs.where((c) => _switchValues[c.$1]).toList();

    return ContainerFormat(
      children: [
        for (int idx = 0; idx < activeConfigs.length; idx++) ...[
          if (idx > 0)
            Divider(height: 24, color: AppColor.tonalBorder(context)),
          _buildSensorAlertRow(context, activeConfigs[idx]),
        ],
      ],
    );
  }

  Widget _buildSensorAlertRow(
    BuildContext context,
    (int, String, String, String, double, double, bool, double) cfg,
  ) {
    final rules = _alertRules[cfg.$2] ?? [];
    return SizedBox(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextFormat(
            text: "${cfg.$3} (${cfg.$4})",
            context: context,
            type: "body",
          ),
          AppSizedBox.height8,
          Wrap(
            alignment: WrapAlignment.start,
            crossAxisAlignment: WrapCrossAlignment.center,
            runSpacing: 8,
            children: [
              for (int i = 0; i < rules.length; i++)
                FilterChipFormat(
                  label: "${rules[i].value.toCleanString()} ${cfg.$4}",
                  isSelected: false,
                  onSelected: (_) => ValueDialog.show(
                    context: context,
                    title: context.l10n.alertas_editar_titulo(cfg.$3),
                    valueDefault: rules[i].value,
                    min: cfg.$5,
                    max: cfg.$6,
                    unit: cfg.$4,
                    allowDecimals: cfg.$7,
                    onSaved: (val) => setState(() {
                      final list = List<AlertRule>.from(
                        _alertRules[cfg.$2] ?? [],
                      );
                      list[i] = AlertRule(condition: "eq", value: val);
                      _alertRules[cfg.$2] = _normalizeRules(list);
                    }),
                    onDeleted: () =>
                        setState(() => _alertRules[cfg.$2]?.removeAt(i)),
                  ),
                ),
              if (rules.length < 4)
                ButtonFormat(
                  type: "icon",
                  icon: AppIcon.add,
                  onConfirm: () => ValueDialog.show(
                    context: context,
                    title: context.l10n.alertas_nueva_titulo(cfg.$3),
                    valueDefault: cfg.$8,
                    min: cfg.$5,
                    max: cfg.$6,
                    unit: cfg.$4,
                    allowDecimals: cfg.$7,
                    onSaved: (val) => setState(() {
                      final list = List<AlertRule>.from(
                        _alertRules.putIfAbsent(cfg.$2, () => []),
                      );
                      if (list.length < 4) {
                        list.add(AlertRule(condition: "eq", value: val));
                      }
                      _alertRules[cfg.$2] = _normalizeRules(list);
                    }),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StepProgressHeader extends StatelessWidget {
  final int currentStep;
  final int totalSteps;

  const _StepProgressHeader({
    required this.currentStep,
    required this.totalSteps,
  });

  @override
  Widget build(BuildContext context) {
    final labels = [
      context.l10n.deposito_paso_identidad,
      context.l10n.deposito_paso_medidas,
      context.l10n.deposito_paso_umbrales,
    ];
    final colorScheme = Theme.of(context).colorScheme;
    final activeFg = AppColor.navActiveFg(context);

    return Row(
      children: [
        for (int i = 0; i < totalSteps; i++) ...[
          if (i > 0) AppSizedBox.width8,
          Expanded(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 240),
              curve: Curves.easeOutCubic,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              decoration: BoxDecoration(
                color: i <= currentStep
                    ? AppColor.navActiveBg(context)
                    : AppColor.tonalBg(context),
                borderRadius: AppBorder.pill,
                border: Border.all(
                  color: i <= currentStep
                      ? AppColor.navActiveBorder(context)
                      : AppColor.tonalBorder(context),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 20,
                    height: 20,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: i <= currentStep
                          ? activeFg
                          : colorScheme.onSurfaceVariant.withValues(alpha: 0.2),
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      "${i + 1}",
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: i <= currentStep
                            ? AppColor.white
                            : colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      labels[i],
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: i == currentStep
                            ? FontWeight.w700
                            : FontWeight.w500,
                        color: i <= currentStep
                            ? activeFg
                            : colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}
