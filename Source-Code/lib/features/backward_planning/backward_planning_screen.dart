import 'package:material_ui/material_ui.dart';
import 'package:morning_momentum/app/state/app_state_scope.dart';
import 'package:morning_momentum/core/theme/app_tokens.dart';
import 'package:morning_momentum/core/utils/time_math.dart';
import 'package:morning_momentum/features/backward_planning/widgets/target_time_card.dart';
import 'package:morning_momentum/features/backward_planning/widgets/timeline_breakdown_card.dart';
import 'package:morning_momentum/shared/widgets/metric_pill.dart';
import 'package:morning_momentum/shared/widgets/section_header.dart';

/// Home screen for backward planning from target arrival to wake-up time.
class BackwardPlanningScreen extends StatelessWidget {
  const BackwardPlanningScreen({super.key});

  Future<void> _pickArrivalTime(BuildContext context) async {
    final controller = AppStateScope.of(context);
    final picked = await showTimePicker(
      context: context,
      initialTime: controller.plan.targetArrival,
    );
    if (picked != null) {
      controller.updateTargetArrival(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = AppStateScope.of(context);
    final plan = controller.plan;

    return ListView(
      padding: const EdgeInsets.all(AppTokens.spaceMd),
      children: [
        TargetTimeCard(
          plan: plan,
          onPickArrival: () => _pickArrivalTime(context),
        ),
        const SizedBox(height: AppTokens.spaceMd),
        Wrap(
          spacing: AppTokens.spaceSm,
          runSpacing: AppTokens.spaceSm,
          children: [
            MetricPill(
              icon: Icons.checklist_rounded,
              label: 'Prep',
              value: TimeMath.formatDuration(plan.totalPrepMinutes),
            ),
            MetricPill(
              icon: Icons.directions_walk_rounded,
              label: 'Commute',
              value: TimeMath.formatDuration(plan.commuteMinutes),
            ),
            MetricPill(
              icon: Icons.local_fire_department_rounded,
              label: 'Streak',
              value: '${controller.currentStreak}d',
              accentColor: AppTokens.onTimeGreen,
            ),
          ],
        ),
        const SizedBox(height: AppTokens.spaceLg),
        const SectionHeader(
          title: 'Backward timeline',
          subtitle: 'Calculated automatically from your arrival anchor',
        ),
        TimelineBreakdownCard(plan: plan),
        const SizedBox(height: AppTokens.spaceLg),
        const SectionHeader(
          title: 'Travel & cushion',
          subtitle: 'Fine-tune commute and safety buffer',
        ),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppTokens.spaceMd),
            child: Column(
              children: [
                _SliderRow(
                  label: 'Commute',
                  valueLabel: TimeMath.formatDuration(plan.commuteMinutes),
                  value: plan.commuteMinutes.toDouble(),
                  min: 5,
                  max: 120,
                  divisions: 23,
                  onChanged: (v) => controller.updateCommuteMinutes(v.round()),
                ),
                const SizedBox(height: AppTokens.spaceSm),
                _SliderRow(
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
        const SizedBox(height: AppTokens.spaceMd),
      ],
    );
  }
}

class _SliderRow extends StatelessWidget {
  const _SliderRow({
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
