import 'package:flutter/material.dart';
import '../../models/user_profile.dart';
import '../../theme/theme.dart';

class ExperienceCard extends StatelessWidget {
  final ExperienceItem experience;
  final bool editable;
  final VoidCallback? onRemove;

  const ExperienceCard({
    super.key,
    required this.experience,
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
            width: 4,
            height: 48,
            decoration: BoxDecoration(
              color: colors.primary,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: AppTheme.spacingSm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(experience.role, style: text.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                const SizedBox(height: AppTheme.spacingXs),
                Text(experience.company, style: text.bodyMedium?.copyWith(color: colors.primary)),
                if (experience.duration.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: AppTheme.spacingXs),
                    child: Text(experience.duration, style: text.bodySmall),
                  ),
                if (experience.description.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: AppTheme.spacingSm),
                    child: Text(experience.description, style: text.bodySmall, maxLines: 3, overflow: TextOverflow.ellipsis),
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
