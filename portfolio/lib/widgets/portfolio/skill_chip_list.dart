import 'package:flutter/material.dart';
import '../../theme/theme.dart';

class SkillChipList extends StatelessWidget {
  final List<String> skills;
  final bool editable;
  final ValueChanged<String>? onRemove;

  const SkillChipList({
    super.key,
    required this.skills,
    this.editable = false,
    this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Wrap(
      spacing: AppTheme.spacingSm,
      runSpacing: AppTheme.spacingSm,
      children: skills.map((skill) {
        return Chip(
          label: Text(skill, style: text.labelMedium?.copyWith(color: colors.primary)),
          deleteIcon: editable
              ? Icon(Icons.close, size: AppTheme.iconSm, color: colors.primary)
              : null,
          onDeleted: editable ? () => onRemove?.call(skill) : null,
          backgroundColor: colors.primary.withOpacity(0.1),
          side: BorderSide(color: colors.primary.withOpacity(0.3)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
          ),
        );
      }).toList(),
    );
  }
}
