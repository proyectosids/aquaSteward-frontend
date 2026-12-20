import 'package:aqua_steward/core/extensions/l10n_extensions.dart';
import 'package:aqua_steward/core/extensions/to_clean_string.dart';
import 'package:aqua_steward/core/theme/app_icon.dart';
import 'package:aqua_steward/core/theme/app_sizedbox.dart';
import 'package:aqua_steward/core/utils/app_validators.dart';
import 'package:aqua_steward/core/widgets/bottom_sheet_format.dart';
import 'package:aqua_steward/core/widgets/button_format.dart';
import 'package:aqua_steward/core/widgets/text_field_format.dart';
import 'package:aqua_steward/core/widgets/text_format.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// Hoja modal inferior para capturar valores numéricos dentro de un rango.
class ValueDialog {
  static Future<void> show({
    required BuildContext context,
    required String title,
    required double valueDefault,
    required double min,
    required double max,
    required String unit,
    String? description,
    bool allowDecimals = false,
    Widget? illustration,
    VoidCallback? onDeleted,
    required ValueChanged<double> onSaved,
  }) {
    final formKey = GlobalKey<FormState>();
    final controller = TextEditingController(
      text: valueDefault.toCleanString(),
    );
    final minStr = min.toCleanString();
    final maxStr = max.toCleanString();

    return BottomSheetFormat(
      title: title,
      children: [
        Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (description != null) ...[
                TextFormat(
                  text: description,
                  context: context,
                  type: "bodySecondary",
                ),
                AppSizedBox.height12,
              ],
              if (illustration != null) ...[
                Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: illustration,
                  ),
                ),
                AppSizedBox.height12,
              ],
              TextFieldFormat(
                maxLength: 6,
                controller: controller,
                keyboardType: TextInputType.numberWithOptions(
                  decimal: allowDecimals,
                ),
                inputFormatters: [
                  if (!allowDecimals) FilteringTextInputFormatter.digitsOnly,
                ],
                labelText: context.l10n.comun_rango(maxStr, minStr, unit),
                icon: AppIcon.edit(context: context),
                validator: (val) => AppValidators.validateNumber(context, val),
              ),
              AppSizedBox.height12,
              ButtonFormat(
                label: context.l10n.comun_guardar,
                formKey: formKey,
                padding: EdgeInsets.zero,
                onConfirm: () {
                  double limitValue = double.parse(controller.text);
                  if (limitValue < min) limitValue = min;
                  if (limitValue > max) limitValue = max;
                  limitValue = double.parse(limitValue.toCleanString());

                  onSaved(limitValue);
                  Navigator.pop(context);
                },
              ),
              if (onDeleted != null) ...[
                AppSizedBox.height8,
                ButtonFormat(
                  type: "text",
                  label: context.l10n.alertas_eliminar,
                  onConfirm: () {
                    onDeleted();
                    Navigator.pop(context);
                  },
                ),
              ],
            ],
          ),
        ),
      ],
    ).show(context);
  }
}
