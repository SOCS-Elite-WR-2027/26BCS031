import 'package:material_ui/material_ui.dart';
import 'package:morning_momentum/app/state/app_state_scope.dart';
import 'package:morning_momentum/core/theme/app_tokens.dart';
import 'package:morning_momentum/core/utils/time_math.dart';
import 'package:morning_momentum/features/backward_planning/widgets/target_time_card.dart';
import 'package:morning_momentum/features/backward_planning/widgets/timeline_breakdown_card.dart';
import 'package:morning_momentum/shared/widgets/metric_pill.dart';
import 'package:morning_momentum/shared/widgets/section_header.dart';

/// Home dashboard showing today's backward-planned wake-up & timeline.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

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
              value:
                  '${controller.completedPrepCount}/${controller.prepSteps.length}',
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
          title: 'Today’s backward timeline',
          subtitle: 'Calculated automatically from your arrival anchor',
        ),
        TimelineBreakdownCard(plan: plan),
        const SizedBox(height: AppTokens.spaceMd),
      ],
    );
  }
}
