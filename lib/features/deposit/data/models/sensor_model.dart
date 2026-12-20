import 'package:aqua_steward/features/deposit/domain/entities/sensor.dart';

class SensorModel extends Sensor {
  const SensorModel({
    super.type,
    super.state,
    super.unit,
    super.minValue,
    super.maxValue,
    super.alertRules,
  });

  Map<String, dynamic> toMap() {
    return {
      "type": type,
      "state": state,
      "unit": unit,
      // Solo se envía si tiene valor, ya que el sensor de turbidez no tiene.
      if (minValue != null) "min_value": minValue,
      "max_value": maxValue,
      if (alertRules != null)
        "alert_rules": alertRules!
            .map((r) => {"condition": r.condition, "value": r.value})
            .toList(),
    };
  }

  factory SensorModel.fromMap(Map<String, dynamic> map) {
    final rawRules = map["alert_rules"] as List<dynamic>?;
    return SensorModel(
      type: map["type"]?.toString() ?? "",
      state: map["state"] as bool? ?? false,
      unit: map["unit"]?.toString() ?? "",
      minValue: (map["min_value"] as num?)?.toDouble(),
      maxValue: (map["max_value"] as num?)?.toDouble(),
      alertRules: rawRules
          ?.map(
            (r) => AlertRule(
              condition: (r as Map<String, dynamic>)["condition"]?.toString() ?? "gte",
              value: (r["value"] as num?)?.toDouble() ?? 0,
            ),
          )
          .toList(),
    );
  }
}
