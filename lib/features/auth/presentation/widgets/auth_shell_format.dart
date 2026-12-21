import 'package:aqua_steward/core/extensions/l10n_extensions.dart';
import 'package:aqua_steward/core/theme/app_breakpoint.dart';
import 'package:aqua_steward/core/theme/app_color.dart';
import 'package:aqua_steward/core/theme/app_sizedbox.dart';
import 'package:aqua_steward/core/widgets/button_format.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

/// Contenedor auth homologado: fondo global claro/oscuro, ondas Pond Ripple, tarjeta glass y barra inferior.
class AuthShellFormat extends StatelessWidget {
  final GlobalKey<FormState>? formKey;
  final String title;
  final String? subtitle;
  final bool showHeroTitle;
  final bool showBackButton;
  final bool cardOnly;
  final String? backLabel;
  final VoidCallback? onBack;
  final List<Widget> children;

  const AuthShellFormat({
    super.key,
    this.formKey,
    required this.title,
    this.subtitle,
    this.showHeroTitle = false,
    this.showBackButton = true,
    this.cardOnly = false,
    this.backLabel,
    this.onBack,
    required this.children,
  });

  /// Construye únicamente la tarjeta glass reutilizable tanto en flujo 3D como en pantalla completa.
  static Widget buildCard(
    BuildContext context, {
    GlobalKey<FormState>? formKey,
    required String title,
    String? subtitle,
    bool showBackButton = true,
    String? backLabel,
    VoidCallback? onBack,
    required List<Widget> children,
  }) {
    final isSmall = AppBreakpoint.isSmallMobile(context);
    final colorScheme = Theme.of(context).colorScheme;
    final canGoBack = onBack != null || Navigator.canPop(context);

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 440),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: isSmall ? 18 : 26,
          vertical: isSmall ? 24 : 32,
        ),
        decoration: AppColor.glassDecoration(
          context,
          borderRadius: BorderRadius.circular(28),
        ),
        child: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: colorScheme.onSurface,
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (subtitle != null) ...[
                AppSizedBox.height8,
                Text(
                  subtitle,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: colorScheme.onSurfaceVariant,
                    fontSize: 13,
                  ),
                ),
              ],
              AppSizedBox.height12,
              ...children,
              if (showBackButton && canGoBack) ...[
                AppSizedBox.height8,
                ButtonFormat.secondary(
                  label: backLabel ?? context.l10n.comun_volver,
                  onPressed: onBack ?? () => Navigator.pop(context),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  /// Marco fijo compartido: marca, título hero opcional, fondo Pond Ripple, tarjeta y barra inferior.
  static Widget buildPage(
    BuildContext context, {
    required bool showHeroTitle,
    required Widget card,
  }) {
    final isSplit = AppBreakpoint.isTablet(context);
    final isSmall = AppBreakpoint.isSmallMobile(context);
    final colorScheme = Theme.of(context).colorScheme;

    final brandBlock = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/images/logo_transparente_AquaSteward.png',
              height: 48,
              excludeFromSemantics: true,
            ),
            AppSizedBox.width8,
            Text(
              'AquaSteward',
              style: TextStyle(
                color: colorScheme.onSurface,
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 240),
          curve: Curves.easeOutCubic,
          alignment: Alignment.topLeft,
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 200),
            opacity: showHeroTitle ? 1 : 0,
            child: showHeroTitle
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AppSizedBox.height12,
                      Text(
                        context.l10n.auth_hero_titulo,
                        style: TextStyle(
                          color: colorScheme.onSurface,
                          fontSize: isSplit ? 40 : (isSmall ? 24 : 30),
                          fontWeight: FontWeight.w800,
                          height: 1.12,
                          letterSpacing: -0.6,
                        ),
                      ),
                    ],
                  )
                : const SizedBox.shrink(),
          ),
        ),
      ],
    );

    final scaffold = Scaffold(
      backgroundColor: Colors.transparent,
      body: _PondRippleViewport(
        child: Stack(
          children: [
            SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(
                    horizontal: isSmall ? 14 : 22,
                    vertical: 28,
                  ),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: AppBreakpoint.desktopMaxWidth,
                    ),
                    child: isSplit
                        ? Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(child: brandBlock),
                              const SizedBox(width: 48),
                              Expanded(child: Center(child: card)),
                            ],
                          )
                        : Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              brandBlock,
                              const SizedBox(height: 24),
                              card,
                            ],
                          ),
                  ),
                ),
              ),
            ),
            const Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: 5,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColor.primary,
                      AppColor.accent,
                      AppColor.parameterTurbidity,
                      AppColor.parameterPH,
                    ],
                    stops: [0.0, 0.34, 0.68, 1.0],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );

    if (Scaffold.maybeOf(context) != null) return scaffold;
    return DecoratedBox(
      decoration: BoxDecoration(gradient: AppColor.backgroundGradient(context)),
      child: scaffold,
    );
  }

  @override
  Widget build(BuildContext context) {
    final card = buildCard(
      context,
      formKey: formKey,
      title: title,
      subtitle: subtitle,
      showBackButton: showBackButton,
      backLabel: backLabel,
      onBack: onBack,
      children: children,
    );
    if (cardOnly) return card;
    return buildPage(context, showHeroTitle: showHeroTitle, card: card);
  }
}

/// Fondo interactivo de ondas Pond Ripple con refracción glass; se pausa en reposo.
class _PondRippleViewport extends StatefulWidget {
  final Widget child;
  const _PondRippleViewport({required this.child});

  @override
  State<_PondRippleViewport> createState() => _PondRippleViewportState();
}

class _PondRippleViewportState extends State<_PondRippleViewport>
    with SingleTickerProviderStateMixin {
  final List<({Offset center, Duration startedAt})> _ripples = [];
  late final Ticker _ticker = createTicker(_onTick);
  Duration _elapsed = Duration.zero;
  static const int _lifeMs = 1500;

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  void _onTick(Duration elapsed) {
    _elapsed = elapsed;
    _ripples.removeWhere(
      (r) => (elapsed - r.startedAt).inMilliseconds >= _lifeMs,
    );
    if (_ripples.isEmpty) _ticker.stop();
    setState(() {});
  }

  void _spawnRipple(Offset position) {
    if (MediaQuery.disableAnimationsOf(context)) return;
    _ripples.add((center: position, startedAt: _elapsed));
    if (!_ticker.isActive) _ticker.start();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerDown: (e) => _spawnRipple(e.localPosition),
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (_ripples.isNotEmpty)
            IgnorePointer(
              child: CustomPaint(
                painter: _PondRipplePainter(
                  ripples: _ripples,
                  elapsed: _elapsed,
                  lifeMs: _lifeMs,
                  isDark: isDark,
                ),
              ),
            ),
          widget.child,
        ],
      ),
    );
  }
}

class _PondRipplePainter extends CustomPainter {
  final List<({Offset center, Duration startedAt})> ripples;
  final Duration elapsed;
  final int lifeMs;
  final bool isDark;

  _PondRipplePainter({
    required this.ripples,
    required this.elapsed,
    required this.lifeMs,
    required this.isDark,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final maxR = size.longestSide * 0.42;
    for (final r in ripples) {
      final raw = ((elapsed - r.startedAt).inMilliseconds / lifeMs).clamp(
        0.0,
        1.0,
      );
      for (var ring = 0; ring < 3; ring++) {
        final t = ((raw - ring * 0.14) / 0.72).clamp(0.0, 1.0);
        if (t <= 0 || t >= 1) continue;
        final radius = Curves.easeOutCubic.transform(t) * maxR;
        final fade = (1.0 - t) * (1.0 - t);

        // Anillo principal de agua con refracción de acento.
        canvas.drawCircle(
          r.center,
          radius,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = (3.2 - ring * 0.8) * (1.0 - t * 0.5)
            ..color = AppColor.parameterAqua.withValues(
              alpha: fade * (isDark ? 0.34 : 0.28),
            ),
        );
        // Reflejo especular cristalino desplazado.
        canvas.drawCircle(
          r.center,
          (radius - 2.0).clamp(0.0, maxR),
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.2
            ..color = Colors.white.withValues(
              alpha: fade * (isDark ? 0.24 : 0.42),
            ),
        );
      }
    }
  }

  @override
  bool shouldRepaint(_PondRipplePainter oldDelegate) => true;
}
