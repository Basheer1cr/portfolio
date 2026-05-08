import 'package:flutter/material.dart';
import '../../models/user_profile.dart';
import '../../theme/theme.dart';

class EducationCard extends StatelessWidget {
  final EducationItem education;
  final bool editable;
  final VoidCallback? onRemove;

  const EducationCard({
    super.key,
    required this.education,
    this.editable = false,
    this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final appColors = Theme.of(context).extension<AppColorsExtension>()!;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppTheme.spacingMd),
      decoration: BoxDecoration(
        color: appColors.cardSurface,
        borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
        border: Border.all(color: colors.outline),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(AppTheme.spacingSm),
            decoration: BoxDecoration(
              color: colors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
            ),
            child: Icon(Icons.school, color: colors.primary, size: AppTheme.iconMd),
          ),
          const SizedBox(width: AppTheme.spacingSm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(education.degree, style: text.titleSmall, maxLines: 2, overflow: TextOverflow.ellipsis),
                const SizedBox(height: AppTheme.spacingXs),
                Text(education.institution, style: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant)),
                if (education.year.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: AppTheme.spacingXs),
                    child: Text(education.year, style: text.bodySmall),
                  ),
              ],
            ),
          ),
          if (editable)
            IconButton(
              icon: Icon(Icons.delete_outline, color: appColors.danger, size: AppTheme.iconMd),
              onPressed: onRemove,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
            ),
        ],
      ),
    );
  }
}
