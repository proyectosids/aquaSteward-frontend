extension NumFormatExtension on num {
  // Redondea primero a máximo 1 decimal y omite .0 en enteros (ej. 5.00001 -> "5", 9.7999 -> "9.8").
  String toCleanString({int maxDecimals = 1}) {
    final rounded = double.parse(toStringAsFixed(maxDecimals));
    return rounded % 1 == 0 ? rounded.toInt().toString() : rounded.toStringAsFixed(maxDecimals);
  }
}
