import 'package:material_ui/material_ui.dart';
import 'package:morning_momentum/app/state/app_state_scope.dart';
import 'package:morning_momentum/core/theme/app_tokens.dart';
import 'package:morning_momentum/core/utils/time_math.dart';
import 'package:morning_momentum/features/schedules/widgets/add_prep_step_sheet.dart';
import 'package:morning_momentum/features/schedules/widgets/prep_step_tile.dart';
import 'package:morning_momentum/shared/widgets/section_header.dart';

/// Plans tab for tuning travel/buffer settings and managing prep schedule steps.
class PlansScreen extends StatelessWidget {
  const PlansScreen({super.key});

  void _openAddSheet(BuildContext context) {
    final controller = AppStateScope.of(context);
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => AddPrepStepSheet(
        onSubmit: (title, duration, category) {
          controller.addPrepStep(
            title: title,
            durationMinutes: duration,
            category: category,
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = AppStateScope.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final plan = controller.plan;
    final steps = controller.prepSteps;
    final progress =
        steps.isEmpty ? 0.0 : controller.completedPrepCount / steps.length;
    var cursor = plan.wakeUpTime;

    return ListView(
      padding: const EdgeInsets.all(AppTokens.spaceMd),
      children: [
        const SectionHeader(
          title: 'Travel & cushion',
          subtitle: 'Adjust commute and buffer to recalculate wake-up time',
        ),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppTokens.spaceMd),
            child: Column(
              children: [
                _PlanSliderRow(
                  label: 'Commute',
                  valueLabel: TimeMath.formatDuration(plan.commuteMinutes),
                  value: plan.commuteMinutes.toDouble(),
                  min: 5,
                  max: 120,
                  divisions: 23,
                  onChanged: (v) => controller.updateCommuteMinutes(v.round()),
                ),
                const SizedBox(height: AppTokens.spaceSm),
                _PlanSliderRow(
                  label: 'Buffer',
                  valueLabel: TimeMath.formatDuration(plan.bufferMinutes),
                  value: plan.bufferMinutes.toDouble(),
                  min: 0,
                  max: 45,
                  divisions: 9,
                  onChanged: (v) => controller.updateBufferMinutes(v.round()),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppTokens.spaceLg),
        SectionHeader(
          title: 'Preparation schedule',
          subtitle:
              '${controller.completedPrepCount}/${steps.length} done • '
              '${TimeMath.formatDuration(plan.totalPrepMinutes)} total',
          trailing: FilledButton.tonalIcon(
            onPressed: () => _openAddSheet(context),
            icon: const Icon(Icons.add_rounded, size: 18),
            label: const Text('Add step'),
          ),
        ),
        if (steps.isNotEmpty) ...[
          ClipRRect(
            borderRadius: BorderRadius.circular(AppTokens.radiusSm),
            child: TweenAnimationBuilder<double>(
              tween: Tween<double>(end: progress),
              duration: AppTokens.animMedium,
              curve: AppTokens.animCurve,
              builder: (context, value, _) {
                return LinearProgressIndicator(
                  value: value,
                  minHeight: 8,
                  backgroundColor: colorScheme.primary.withValues(alpha: 0.12),
                );
              },
            ),
          ),
          const SizedBox(height: AppTokens.spaceMd),
        ],
        if (steps.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(AppTokens.spaceLg),
              child: Text(
                'No preparation steps yet. Tap "Add step" to build your routine.',
                textAlign: TextAlign.center,
              ),
            ),
          )
        else
          for (final step in steps)
            Builder(
              builder: (context) {
                final stepStart = cursor;
                cursor = TimeMath.addMinutes(cursor, step.durationMinutes);
                return PrepStepTile(
                  step: step,
                  startTime: stepStart,
                  onToggle: () => controller.togglePrepStep(step.id),
                  onDelete: () => controller.removePrepStep(step.id),
                );
              },
            ),
      ],
    );
  }
}

class _PlanSliderRow extends StatelessWidget {
  const _PlanSliderRow({
    required this.label,
    required this.valueLabel,
    required this.value,
    required this.min,
    required this.max,
    required this.divisions,
    required this.onChanged,
  });

  final String label;
  final String valueLabel;
  final double value;
  final double min;
  final double max;
  final int divisions;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
            ),
            Text(
              valueLabel,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: Theme.of(context).colorScheme.primary,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
            ),
          ],
        ),
        Slider(
          value: value.clamp(min, max),
          min: min,
          max: max,
          divisions: divisions,
          onChanged: onChanged,
        ),
      ],
    );
  }
}
