import 'dart:async';
import 'package:aqua_steward/core/storage/session_storage.dart';
import 'package:aqua_steward/core/theme/app_border.dart';
import 'package:aqua_steward/core/theme/app_color.dart';
import 'package:aqua_steward/core/widgets/text_format.dart';
import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';

/// Toast superior en Overlay raíz para mostrarse incluso sobre modales y bottom sheets.
class SnackBarFormat {
  static OverlayEntry? _entry;
  static Timer? _timer;

  final BuildContext context;
  final String message;
  final bool? isError;

  SnackBarFormat({required this.context, required this.message, this.isError});

  void show() {
    final overlay =
        SessionStorage.navigatorKey.currentState?.overlay ??
        Overlay.maybeOf(context, rootOverlay: true);
    if (overlay == null) return;
    _timer?.cancel();
    _entry?.remove();

    final error = isError == true;
    _entry = OverlayEntry(
      builder: (_) => Positioned(
        top: 10,
        left: 16,
        right: 16,
        child: SafeArea(
          bottom: false,
          child: IgnorePointer(
            child: Material(
              color: Colors.transparent,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  color: error ? AppColor.error : AppColor.primary,
                  borderRadius: AppBorder.all16,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.18),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    HugeIcon(
                      icon: error
                          ? HugeIcons.strokeRoundedAlertCircle
                          : HugeIcons.strokeRoundedCheckmarkCircle02,
                      color: AppColor.white,
                      size: 20,
                    ),
                    const SizedBox(width: 10),
                    Expanded(child: TextFormat(text: message, type: "bodyWhite")),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
    overlay.insert(_entry!);
    _timer = Timer(const Duration(milliseconds: 3000), () {
      _entry?.remove();
      _entry = null;
    });
  }
}
