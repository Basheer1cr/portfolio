import 'package:flutter/material.dart';
import '../../models/user_profile.dart';
import '../../theme/theme.dart';

class ProjectCard extends StatelessWidget {
  final ProjectItem project;
  final int index;
  final bool editable;
  final VoidCallback? onRemove;

  const ProjectCard({
    super.key,
    required this.project,
    required this.index,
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(AppTheme.spacingSm),
                decoration: BoxDecoration(
                  color: colors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
                ),
                child: Icon(Icons.code, color: colors.primary, size: AppTheme.iconMd),
              ),
              const SizedBox(width: AppTheme.spacingSm),
              Expanded(
                child: Text(project.name, style: text.titleMedium, maxLines: 1, overflow: TextOverflow.ellipsis),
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
          if (project.description.isNotEmpty) ...[
            const SizedBox(height: AppTheme.spacingSm),
            Text(project.description, style: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant), maxLines: 3, overflow: TextOverflow.ellipsis),
          ],
          if (project.techStack.isNotEmpty) ...[
            const SizedBox(height: AppTheme.spacingSm),
            Text(project.techStack, style: text.labelMedium?.copyWith(color: colors.primary)),
          ],
          if (project.link.isNotEmpty) ...[
            const SizedBox(height: AppTheme.spacingXs),
            Text(project.link, style: text.bodySmall?.copyWith(color: colors.onSurfaceVariant), maxLines: 1, overflow: TextOverflow.ellipsis),
          ],
        ],
      ),
    );
  }
}
