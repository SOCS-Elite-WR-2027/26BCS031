import 'package:material_ui/material_ui.dart';
import 'package:morning_momentum/core/models/prep_step.dart';
import 'package:morning_momentum/core/theme/app_tokens.dart';
import 'package:morning_momentum/core/utils/time_math.dart';

/// Displays a single preparation step with smooth completion animation.
class PrepStepTile extends StatelessWidget {
  const PrepStepTile({
    super.key,
    required this.step,
    required this.startTime,
    required this.onToggle,
    required this.onDelete,
  });

  final PrepStep step;
  final TimeOfDay startTime;
  final VoidCallback onToggle;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: AnimatedContainer(
        duration: AppTokens.animFast,
        curve: AppTokens.animCurve,
        decoration: BoxDecoration(
          color: step.isCompleted
              ? colorScheme.primaryContainer.withValues(alpha: 0.45)
              : colorScheme.surface,
          borderRadius: BorderRadius.circular(AppTokens.radiusMd),
          border: Border.all(
            color: step.isCompleted
                ? colorScheme.primary.withValues(alpha: 0.3)
                : colorScheme.outlineVariant,
          ),
        ),
        child: Material(
          type: MaterialType.transparency,
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 4,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppTokens.radiusMd),
            ),
            leading: Checkbox(
              value: step.isCompleted,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
              ),
              onChanged: (_) => onToggle(),
            ),
            title: AnimatedOpacity(
              duration: AppTokens.animFast,
              opacity: step.isCompleted ? 0.6 : 1.0,
              child: Text(
                step.title,
                style: textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  decoration:
                      step.isCompleted ? TextDecoration.lineThrough : null,
                ),
              ),
            ),
            subtitle: Text(
              '${TimeMath.format12h(startTime)}  •  ${step.durationMinutes}m  •  ${step.category.label}',
              style: textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
            trailing: IconButton(
              icon: Icon(
                Icons.delete_outline_rounded,
                color: colorScheme.onSurfaceVariant,
              ),
              tooltip: 'Remove step',
              onPressed: onDelete,
            ),
            onTap: onToggle,
          ),
        ),
      ),
    );
  }
}
