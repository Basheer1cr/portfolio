import 'package:flutter/material.dart';
import '../../theme/theme.dart';

class InfoCard extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;

  const InfoCard({super.key, required this.child, this.onTap});

  @override
  Widget build(BuildContext context) {
    final appColors =
    Theme.of(context).extension<AppColorsExtension>()!;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(AppTheme.spacingMd),
        decoration: BoxDecoration(
          color: appColors.cardSurface,
          borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
          border: Border.all(
            color: Theme.of(context).colorScheme.outline,
          ),
        ),
        child: child,
      ),
    );
  }
}
