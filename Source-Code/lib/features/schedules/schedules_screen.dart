import 'package:material_ui/material_ui.dart';
import 'package:morning_momentum/app/state/app_state_scope.dart';
import 'package:morning_momentum/core/theme/app_tokens.dart';
import 'package:morning_momentum/core/utils/time_math.dart';
import 'package:morning_momentum/features/schedules/widgets/add_prep_step_sheet.dart';
import 'package:morning_momentum/features/schedules/widgets/prep_step_tile.dart';
import 'package:morning_momentum/shared/widgets/section_header.dart';

/// Screen for managing ordered morning preparation steps and durations.
class SchedulesScreen extends StatelessWidget {
  const SchedulesScreen({super.key});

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
    final steps = controller.prepSteps;
    final progress =
        steps.isEmpty ? 0.0 : controller.completedPrepCount / steps.length;
    var cursor = controller.plan.wakeUpTime;

    return Scaffold(
      body: ListView(
        padding: const EdgeInsets.all(AppTokens.spaceMd),
        children: [
          SectionHeader(
            title: 'Preparation schedule',
            subtitle:
                '${controller.completedPrepCount}/${steps.length} done • '
                '${TimeMath.formatDuration(controller.plan.totalPrepMinutes)} total',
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
                  'No preparation steps yet. Add your first morning task.',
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
      ),
    );
  }
}
