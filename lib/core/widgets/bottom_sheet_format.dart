import 'dart:ui';
import 'package:aqua_steward/core/theme/app_color.dart';
import 'package:aqua_steward/core/widgets/text_format.dart';
import 'package:flutter/material.dart';

/// Hoja modal inferior reutilizable con estilo glassmorphism.
class BottomSheetFormat extends StatelessWidget {
  final String? title;
  final Widget? content;
  final List<Widget> children;

  const BottomSheetFormat({
    super.key,
    required this.title,
    required this.children,
  }) : content = null;

  const BottomSheetFormat.content(this.content, {super.key, this.title})
    : children = const [];

  /// Muestra el bottom sheet en pantalla y retorna el resultado al cerrarse.
  Future<T?> show<T>(BuildContext context) {
    return showModalBottomSheet<T>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: false,
      backgroundColor: Colors.transparent,
      barrierColor: AppColor.glassBarrierColor(context),
      builder: (_) => this,
    );
  }

  @override
  Widget build(BuildContext context) {
    const radius = BorderRadius.vertical(top: Radius.circular(24));
    final colorScheme = Theme.of(context).colorScheme;

    return ClipRRect(
      borderRadius: radius,
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: AppColor.glassBlur,
          sigmaY: AppColor.glassBlur,
        ),
        child: Container(
          decoration: AppColor.glassDecoration(
            context,
            borderRadius: radius,
            border: Border(top: BorderSide(color: AppColor.glassStroke(context))),
          ),
          child: SafeArea(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.sizeOf(context).height * 0.9,
              ),
              child: Padding(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.viewInsetsOf(context).bottom,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Center(
                            child: Container(
                              width: 36,
                              height: 4,
                              margin: const EdgeInsets.only(bottom: 12),
                              decoration: BoxDecoration(
                                color: colorScheme.onSurfaceVariant.withValues(
                                  alpha: 0.35,
                                ),
                                borderRadius: BorderRadius.circular(999),
                              ),
                            ),
                          ),
                          if (title != null)
                            TextFormat(
                              text: title!,
                              context: context,
                              type: "subtitle",
                            ),
                        ],
                      ),
                    ),
                    Flexible(
                      child: SingleChildScrollView(
                        physics: const ClampingScrollPhysics(),
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [?content, ...children],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
