import 'dart:math' as math;
import 'package:aqua_steward/core/extensions/to_clean_string.dart';
import 'package:aqua_steward/core/theme/app_color.dart';
import 'package:flutter/material.dart';

/// Réplica Flutter del TankFormat web con ondas sinusoidales continuas y volumen debajo del tanque.
class DepositLevel extends StatefulWidget {
  final double level;
  final double? volumeLiters;
  final double? capacityLiters;

  const DepositLevel({
    super.key,
    required this.level,
    this.volumeLiters,
    this.capacityLiters,
  });

  @override
  State<DepositLevel> createState() => _DepositLevelState();
}

class _DepositLevelState extends State<DepositLevel>
    with SingleTickerProviderStateMixin {
  late final AnimationController _waveController;

  @override
  void initState() {
    super.initState();
    _waveController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3500),
    )..repeat();
  }

  @override
  void dispose() {
    _waveController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final targetLevel = widget.level.isFinite
        ? widget.level.clamp(0.0, 100.0)
        : 0.0;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0.0, end: targetLevel),
            duration: disableAnimations
                ? Duration.zero
                : const Duration(milliseconds: 800),
            curve: Curves.easeOut,
            builder: (context, animatedLevel, _) {
              return AnimatedBuilder(
                animation: _waveController,
                builder: (context, _) {
                  final phase = disableAnimations
                      ? 0.0
                      : _waveController.value * 2 * math.pi;
                  return AspectRatio(
                    aspectRatio: 1.0,
                    child: CustomPaint(
                      painter: _WebTankPainter(
                        levelPercent: animatedLevel,
                        phase: phase,
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
        const SizedBox(height: 6),
        Text(
          widget.volumeLiters != null
              ? "${widget.volumeLiters!.toCleanString()} L"
              : "-- L",
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w700,
            color: colorScheme.onSurface,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
        if (widget.capacityLiters != null && widget.capacityLiters! > 0)
          Text(
            "/ ${widget.capacityLiters!.toCleanString()} L",
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodySmall?.copyWith(
              fontSize: 12,
              color: colorScheme.onSurfaceVariant,
            ),
          ),
      ],
    );
  }
}

class _WebTankPainter extends CustomPainter {
  final double levelPercent;
  final double phase;

  _WebTankPainter({required this.levelPercent, required this.phase});

  Path _tankInteriorPath() {
    return Path()
      ..moveTo(77, 77)
      ..quadraticBezierTo(77, 52, 170, 52)
      ..quadraticBezierTo(263, 52, 263, 77)
      ..lineTo(275, 281)
      ..quadraticBezierTo(275, 310, 170, 310)
      ..quadraticBezierTo(65, 310, 65, 281)
      ..close();
  }

  Path _buildWavePath(double time, double amplitude, double shift, double baseY) {
    final path = Path()..moveTo(-30, baseY);
    for (double x = -30; x <= 370; x += 6) {
      final y = baseY +
          math.sin(x / 43 + time + shift) * amplitude +
          math.sin(x / 24 - time * 0.7 + shift) * 2;
      path.lineTo(x, y);
    }
    return path
      ..lineTo(370, 360)
      ..lineTo(-30, 360)
      ..close();
  }

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 340.0, size.height / 340.0);

    final interior = _tankInteriorPath();

    // Carcasa translúcida del tinaco.
    final casingPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        colors: [
          AppColor.parameterAqua.withValues(alpha: 0.14),
          AppColor.accentLight.withValues(alpha: 0.20),
          AppColor.accent.withValues(alpha: 0.18),
        ],
        stops: const [0.0, 0.45, 1.0],
      ).createShader(const Rect.fromLTWH(65, 52, 210, 258));
    canvas.drawPath(interior, casingPaint);

    // Nivel de agua animado con doble onda sinusoidal.
    if (levelPercent > 0) {
      final waterY = 310.0 - (258.0 * levelPercent) / 100.0;
      canvas.save();
      canvas.clipPath(interior);

      final backWave = _buildWavePath(-phase * 0.7, 6, 1.8, waterY - 4);
      canvas.drawPath(
        backWave,
        Paint()..color = AppColor.parameterAqua.withValues(alpha: 0.45),
      );

      final frontWave = _buildWavePath(phase, 8, 0, waterY);
      final waterShader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [AppColor.parameterAqua, AppColor.accent, AppColor.primary],
        stops: [0.0, 0.55, 1.0],
      ).createShader(Rect.fromLTWH(65, waterY - 10, 210, 320 - waterY));
      canvas.drawPath(frontWave, Paint()..shader = waterShader);

      canvas.restore();
    }

    // Relieves sutiles del contorno y costillas.
    final contourPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..color = AppColor.parameterAqua.withValues(alpha: 0.22);
    canvas.drawPath(interior, contourPaint);
    for (final rib in const [
      (73.0, 119.0, 138.0, 267.0),
      (71.0, 164.0, 183.0, 269.0),
      (68.0, 209.0, 228.0, 272.0),
      (66.0, 254.0, 273.0, 274.0),
    ]) {
      final ribPath = Path()
        ..moveTo(rib.$1, rib.$2)
        ..quadraticBezierTo(170, rib.$3, rib.$4, rib.$2);
      canvas.drawPath(ribPath, contourPaint);
      final highlightPath = Path()
        ..moveTo(rib.$1, rib.$2 + 2)
        ..quadraticBezierTo(170, rib.$3 + 2, rib.$4, rib.$2 + 2);
      canvas.drawPath(
        highlightPath,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.0
          ..color = Colors.white.withValues(alpha: 0.45),
      );
    }

    // Tapa y cuello estilizado.
    final neckPath = Path()
      ..moveTo(129, 55)
      ..lineTo(129, 40)
      ..quadraticBezierTo(170, 28, 211, 40)
      ..lineTo(211, 55)
      ..quadraticBezierTo(170, 65, 129, 55)
      ..close();
    canvas.drawPath(neckPath, Paint()..color = const Color(0xFF1E293B));
    canvas.drawOval(
      Rect.fromCenter(center: const Offset(170, 40), width: 82, height: 16),
      Paint()..color = const Color(0xFF334155),
    );

    // Reflejo vertical suave.
    canvas.drawLine(
      const Offset(88, 95),
      const Offset(82, 270),
      Paint()
        ..color = Colors.white.withValues(alpha: 0.40)
        ..strokeWidth = 5
        ..strokeCap = StrokeCap.round,
    );

    // Píldora indicadora de porcentaje únicamente.
    final pillRect = RRect.fromRectAndRadius(
      const Rect.fromLTWH(90, 158, 160, 54),
      const Radius.circular(20),
    );
    canvas.drawRRect(
      pillRect,
      Paint()..color = const Color(0xFF0F172A).withValues(alpha: 0.82),
    );
    canvas.drawRRect(
      pillRect,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.0
        ..color = Colors.white.withValues(alpha: 0.20),
    );

    final textPainter = TextPainter(
      text: TextSpan(
        text: "${levelPercent.toCleanString()} %",
        style: const TextStyle(
          color: Colors.white,
          fontSize: 34,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.5,
        ),
      ),
      textDirection: TextDirection.ltr,
      textAlign: TextAlign.center,
    )..layout(minWidth: 160, maxWidth: 160);
    textPainter.paint(canvas, Offset(90, 158 + (54 - textPainter.height) / 2));

    canvas.restore();
  }

  @override
  bool shouldRepaint(_WebTankPainter oldDelegate) {
    return oldDelegate.levelPercent != levelPercent || oldDelegate.phase != phase;
  }
}
