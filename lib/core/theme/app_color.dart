import 'package:flutter/material.dart';

class AppColor {
  // MODO OSCURO
  static const Color background = Color(0xFF010915);
  static const Color backgroundDeep = Color(0xFF0A1D3A);
  static const Color container = Color(0xFF111A27);
  static const Color primary = Color(0xFF173B67);
  static const Color containerContrast = primary;
  static const Color accent = Color(0xFF1D6FD6);
  static const Color accentLight = Color(0xFF60A5FA);

  static const Color inactive = Colors.white24;

  // Tipografía Modo Oscuro
  static const Color white = Color(0xFFFFFFFF);
  static const Color whiteSecondary = Color(0xFF94A3B8);

  // MODO CLARO
  static const Color backgroundLight = Color(0xFFF5F5F5);
  static const Color containerContrastLight = Color(0xFFE2E8F0);

  // Tipografía Modo Claro
  static const Color black = Color(0xFF0F172A);
  static const Color blackSecondary = Color(0xFF475569);
  static const Color inactiveLight = Color(0x1F000000);

  // ESTÁTICOS (Parámetros del agua)
  static const Color parameterAqua = Color(0xFF4A90E2);
  static const Color parameterTurbidity = Color(0xFF00B8D4);
  static const Color parameterPH = Color(0xFFA66DD4);

  // Colores Reactivos
  static const Color error = Color(0xFFEF4444);
  static const Color success = Color(0xFF016475);
  static const Color warning = Color(0xFFF59E0B);

  // GLASSMORPHISM E INPUTS
  static const double glassBlur = 14;
  static const Color glassBorder = Color(0x240F172A);
  static const Color glassBorderDark = Color(0x38FFFFFF);
  static const Color glassInput = Color(0x99FFFFFF);
  static const Color glassInputDark = Color(0x660F172A);

  static bool _isDark(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark;

  // Fondo translúcido simétrico (52%) para capas flotantes con blur real.
  static Color glassBg(BuildContext context) =>
      _isDark(context) ? const Color(0x85111A27) : const Color(0x85FFFFFF);

  // Borde sutil para capas flotantes y divisores dentro de sheets.
  static Color glassStroke(BuildContext context) =>
      _isDark(context) ? glassBorderDark : glassBorder;

  // Fondo oscurecido detrás de modales y diálogos.
  static Color glassBarrierColor(BuildContext context) =>
      _isDark(context) ? const Color(0x4D010915) : const Color(0x240F172A);

  // Decoración glass unificada para tarjetas y capas flotantes.
  static BoxDecoration glassDecoration(
    BuildContext context, {
    BorderRadius? borderRadius,
    BoxBorder? border,
    Color? color,
  }) => BoxDecoration(
    color: color,
    gradient: color == null ? _floatingGlassGradient(context) : null,
    borderRadius: borderRadius ?? BorderRadius.circular(24),
    border: border ?? Border.all(color: glassStroke(context)),
    boxShadow: [
      BoxShadow(
        color: _isDark(context)
            ? const Color(0x6B010915)
            : const Color(0x200F172A),
        blurRadius: 28,
        offset: const Offset(0, 12),
      ),
    ],
  );

  static LinearGradient _floatingGlassGradient(BuildContext context) =>
      LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: _isDark(context)
            ? const [Color(0x80111A27), Color(0x5C111A27)]
            : const [Color(0x8AFFFFFF), Color(0x5EFFFFFF)],
      );

  // Degradado oscuro global manteniendo #010915.
  static const LinearGradient darkBackgroundGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF0A1D3A), Color(0xFF041022), background],
    stops: [0.0, 0.52, 1.0],
  );

  // Degradado global de fondo según tema manteniendo #F5F5F5 y #010915.
  static LinearGradient backgroundGradient(BuildContext context) =>
      _isDark(context)
      ? darkBackgroundGradient
      : const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFDCE6F4), Color(0xFFECEFF5), backgroundLight],
          stops: [0.0, 0.52, 1.0],
        );

  // Relleno y borde tonal compartido (filtros inactivos, bloques de métricas).
  static Color tonalBg(BuildContext context) =>
      Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.06);

  static Color tonalBorder(BuildContext context) =>
      Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.16);

  // Colores de pestaña activa en BottomBar y SideBar usando acento #1D6FD6.
  static Color navActiveBg(BuildContext context) =>
      accent.withValues(alpha: _isDark(context) ? 0.20 : 0.14);

  static Color navActiveBorder(BuildContext context) =>
      accent.withValues(alpha: _isDark(context) ? 0.30 : 0.24);

  static Color navActiveFg(BuildContext context) =>
      _isDark(context) ? accentLight : accent;
}
