import 'dart:convert';
import 'package:flutter/material.dart';
import '../../theme/theme.dart';

class ProfileAvatar extends StatelessWidget {
  final String? photoBase64;
  final double size;
  final VoidCallback? onTap;
  final bool showEditIcon;

  const ProfileAvatar({
    super.key,
    this.photoBase64,
    this.size = AppTheme.avatarLg,
    this.onTap,
    this.showEditIcon = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        children: [
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: colors.surfaceContainerHighest,
              border: Border.all(color: colors.primary, width: AppTheme.borderThick),
              image: photoBase64 != null && photoBase64!.isNotEmpty
                  ? DecorationImage(
                image: MemoryImage(base64Decode(photoBase64!)),
                fit: BoxFit.cover,
              )
                  : null,
            ),
            child: photoBase64 == null || photoBase64!.isEmpty
                ? Icon(Icons.person, size: size * 0.5, color: colors.onSurfaceVariant)
                : null,
          ),
          if (showEditIcon)
            Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(AppTheme.spacingXs),
                decoration: BoxDecoration(
                  color: colors.primary,
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.camera_alt, size: AppTheme.iconSm, color: colors.onPrimary),
              ),
            ),
        ],
      ),
    );
  }
}
