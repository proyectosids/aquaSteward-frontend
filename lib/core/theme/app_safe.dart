import 'package:aqua_steward/core/theme/app_padding.dart';
import 'package:flutter/material.dart';

// Widget para mantener seguro y permitir scroll en la pantalla.
class AppSafe extends StatelessWidget {
  final Widget child;
  final Future<void> Function()? onRefresh;
  final bool isScrollable;

  const AppSafe({
    super.key,
    required this.child,
    this.onRefresh,
    this.isScrollable = true,
  });

  @override
  Widget build(BuildContext context) {
    Widget content = child;

    if (isScrollable) {
      content = LayoutBuilder(
        builder: (context, constraints) {
          final scrollContent = SingleChildScrollView(
            padding: EdgeInsets.only(
              bottom: MediaQuery.paddingOf(context).bottom + 12,
            ),
            // Permitirá deslizar o refrescar siempre.
            physics: const AlwaysScrollableScrollPhysics(),
            // Se asegura que el contenido no se desborde en pantallas pequeñas.
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constraints.maxHeight,
                minWidth: constraints.maxWidth,
              ),
              child: child,
            ),
          );

          return onRefresh != null
              ? RefreshIndicator(
                  color: Theme.of(context).colorScheme.onSurface,
                  onRefresh: onRefresh!,
                  child: scrollContent,
                )
              : scrollContent;
        },
      );

      // Aplica márgenes laterales solo cuando hay scroll.
      content = Padding(
        padding: AppPadding.symmetric0_16,
        child: content,
      );
    }

    return SafeArea(bottom: !isScrollable, child: content);
  }
}
