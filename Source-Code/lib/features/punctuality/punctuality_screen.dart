import 'package:material_ui/material_ui.dart';
import 'package:morning_momentum/app/state/app_state_scope.dart';
import 'package:morning_momentum/core/theme/app_tokens.dart';
import 'package:morning_momentum/features/punctuality/widgets/punctuality_log_tile.dart';
import 'package:morning_momentum/features/punctuality/widgets/streak_summary_card.dart';
import 'package:morning_momentum/shared/widgets/section_header.dart';

/// Screen for logging actual departures and tracking punctuality trends.
class PunctualityScreen extends StatelessWidget {
  const PunctualityScreen({super.key});

  Future<void> _logDeparture(BuildContext context) async {
    final controller = AppStateScope.of(context);
    final picked = await showTimePicker(
      context: context,
      initialTime: controller.plan.leaveDoorTime,
      helpText: 'Actual departure time',
    );
    if (picked == null) return;
    controller.logDeparture(actualDeparture: picked);
  }

  @override
  Widget build(BuildContext context) {
    final controller = AppStateScope.of(context);
    final entries = controller.punctualityEntries;

    return ListView(
      padding: const EdgeInsets.all(AppTokens.spaceMd),
      children: [
        StreakSummaryCard(
          streakDays: controller.currentStreak,
          onTimeRate: controller.onTimeRate,
          totalLogs: entries.length,
        ),
        const SizedBox(height: AppTokens.spaceLg),
        SectionHeader(
          title: 'Departure log',
          subtitle: 'Compare actual exit time against your planned door time',
          trailing: FilledButton.icon(
            onPressed: () => _logDeparture(context),
            icon: const Icon(Icons.add_task_rounded),
            label: const Text('Log today'),
          ),
        ),
        if (entries.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(AppTokens.spaceLg),
              child: Text(
                'No departures logged yet. Tap "Log today" when you head out.',
                textAlign: TextAlign.center,
              ),
            ),
          )
        else
          for (final entry in entries) PunctualityLogTile(entry: entry),
      ],
    );
  }
}
