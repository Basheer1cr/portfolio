import 'package:flutter/material.dart';
import '../../theme/theme.dart';

class EmptyState extends StatelessWidget {
  final IconData icon;
  final String message;

  const EmptyState({super.key, required this.icon, required this.message});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppTheme.spacingLg),
      child: Column(
        children: [
          Icon(icon, size: AppTheme.iconXl, color: colors.onSurfaceVariant),
          const SizedBox(height: AppTheme.spacingSm),
          Text(message, style: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant)),
        ],
      ),
    );
  }
}
