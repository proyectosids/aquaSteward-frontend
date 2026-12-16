import 'package:aqua_steward/core/error/result_handler.dart';
import 'package:aqua_steward/core/extensions/l10n_extensions.dart';
import 'package:aqua_steward/core/theme/app_icon.dart';
import 'package:aqua_steward/core/theme/app_sizedbox.dart';
import 'package:aqua_steward/core/widgets/bottom_sheet_format.dart';
import 'package:aqua_steward/core/widgets/button_format.dart';
import 'package:aqua_steward/core/widgets/dropdown_format.dart';
import 'package:aqua_steward/core/widgets/filter_chip_format.dart';
import 'package:aqua_steward/core/widgets/snack_bar_format.dart';
import 'package:aqua_steward/core/widgets/text_format.dart';
import 'package:aqua_steward/features/deposit/domain/entities/deposit.dart';
import 'package:aqua_steward/features/reading/presentation/providers/reading_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DialogExportCsv {
  static void show({required BuildContext context, required Deposit deposit}) {
    final sensorTypes = deposit.activeSensorTypes;
    if (sensorTypes.isEmpty) {
      SnackBarFormat(
        context: context,
        message: context.l10n.snackbar_csv_sin_datos,
      ).show();
      return;
    }

    final Map<String, bool> selectedSensors = {
      for (final type in sensorTypes) type: true,
    };
    String tempFilter = "Dia";

    BottomSheetFormat.content(
      StatefulBuilder(
        builder: (sheetCtx, setStateSheet) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormat(
                text: context.l10n.csv_nota_desc,
                type: "bodySecondary",
                context: context,
              ),
              AppSizedBox.height12,
              TextFormat(
                text: context.l10n.csv_seleccionar_sensores,
                type: "body",
                context: context,
              ),
              AppSizedBox.height8,
              Row(
                children: [
                  for (int i = 0; i < sensorTypes.length; i++) ...[
                    if (i > 0) AppSizedBox.width8,
                    Expanded(
                      child: FilterChipFormat(
                        label: switch (sensorTypes[i]) {
                          "HC-SR04" => context.l10n.sensor_nivel,
                          "PH-4502C" => context.l10n.sensor_ph,
                          "TS300B" => context.l10n.sensor_turbidez,
                          _ => sensorTypes[i],
                        },
                        isSelected: selectedSensors[sensorTypes[i]] ?? false,
                        onSelected: (val) => setStateSheet(
                          () => selectedSensors[sensorTypes[i]] = val,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
              AppSizedBox.height12,
              DropdownFormat<String>(
                value: tempFilter,
                labelText: context.l10n.csv_rango_temporal,
                prefixIcon: AppIcon.calendarMonth(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
                items: [
                  DropdownMenuItem(
                    value: "Dia",
                    child: Text(context.l10n.csv_rango_dia),
                  ),
                  DropdownMenuItem(
                    value: "Semana",
                    child: Text(context.l10n.csv_rango_semana),
                  ),
                  DropdownMenuItem(
                    value: "Mes",
                    child: Text(context.l10n.csv_rango_mes),
                  ),
                ],
                onChanged: (value) {
                  if (value != null) setStateSheet(() => tempFilter = value);
                },
              ),
              AppSizedBox.height12,
              ButtonFormat(
                padding: EdgeInsets.zero,
                label: context.l10n.reporte_exportar_csv,
                onConfirm: () async {
                  final chosenSensors = selectedSensors.entries
                      .where((e) => e.value)
                      .map((e) => e.key)
                      .toList();
                  if (chosenSensors.isEmpty) return;

                  Navigator.pop(sheetCtx);
                  SnackBarFormat(
                    context: context,
                    message: context.l10n.snackbar_csv_exportando,
                  ).show();

                  final result = await context
                      .read<ReadingProvider>()
                      .exportReadings(
                        depositId: deposit.id ?? "",
                        sensorTypes: chosenSensors,
                        depositName: deposit.name ?? "",
                        filter: tempFilter,
                      );
                  if (!context.mounted) return;
                  context.processResult(result);
                },
              ),
            ],
          );
        },
      ),
      title: context.l10n.csv_dialogo_titulo,
    ).show(context);
  }
}
