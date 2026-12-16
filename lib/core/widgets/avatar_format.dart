import 'package:aqua_steward/core/theme/app_color.dart';
import 'package:aqua_steward/core/theme/app_icon.dart';
import 'package:flutter/material.dart';

/// Avatar circular unificado manteniendo el diseño original de AquaSteward (anillo exterior, fondo neutro y badge de edición).
class AvatarFormat extends StatelessWidget {
  final String? name;
  final String? initials;
  final String? avatarUrl;
  final double size;
  final VoidCallback? onEditTap;

  const AvatarFormat({
    super.key,
    this.name,
    this.initials,
    this.avatarUrl,
    this.size = 42,
    this.onEditTap,
  });

  static String extractInitials(String rawName) {
    final parts = rawName
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .toList();
    if (parts.isEmpty) return '?';
    if (parts.length == 1) {
      return parts.first.characters.first.toUpperCase();
    }
    return (parts.first.characters.first + parts[1].characters.first)
        .toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final trimmedUrl = avatarUrl?.trim();
    final hasImage = trimmedUrl != null && trimmedUrl.isNotEmpty;
    final resolvedInitials = (initials != null && initials!.trim().isNotEmpty)
        ? initials!.trim().toUpperCase()
        : extractInitials(name ?? '');
    final isLarge = size >= 72;
    final textStyle = (isLarge
            ? Theme.of(context).textTheme.titleLarge
            : Theme.of(context).textTheme.bodyMedium)
        ?.copyWith(color: colorScheme.onSurface, fontWeight: FontWeight.w700);

    return GestureDetector(
      onTap: onEditTap,
      child: Stack(
        alignment: Alignment.bottomRight,
        clipBehavior: Clip.none,
        children: [
          Container(
            padding: EdgeInsets.all(isLarge ? 3 : 2),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColor.primary.withValues(alpha: 0.4),
                width: isLarge ? 2 : 1.5,
              ),
            ),
            child: CircleAvatar(
              radius: size / 2,
              backgroundColor: Theme.of(context).scaffoldBackgroundColor,
              backgroundImage: hasImage ? NetworkImage(trimmedUrl) : null,
              child: hasImage ? null : Text(resolvedInitials, style: textStyle),
            ),
          ),
          if (onEditTap != null)
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: AppColor.primary,
                shape: BoxShape.circle,
                border: Border.all(color: colorScheme.surface, width: 1.5),
              ),
              child: AppIcon.edit(size: 13, color: AppColor.white),
            ),
        ],
      ),
    );
  }
}
