import 'package:material_ui/material_ui.dart';
import 'package:morning_momentum/core/models/morning_plan.dart';
import 'package:morning_momentum/core/models/reminder_rule.dart';
import 'package:morning_momentum/core/utils/time_math.dart';

/// Computes concrete trigger times for [ReminderRule]s against a [MorningPlan]
/// and provides a clean hook for platform notification plugins.
class ReminderScheduler {
  /// Resolves the exact [TimeOfDay] a [rule] fires for the given [plan].
  TimeOfDay resolveTriggerTime(ReminderRule rule, MorningPlan plan) {
    final anchorTime = switch (rule.anchor) {
      ReminderAnchor.wakeUp => plan.wakeUpTime,
      ReminderAnchor.leaveDoor => plan.leaveDoorTime,
      ReminderAnchor.targetArrival => plan.targetArrival,
    };
    return TimeMath.addMinutes(anchorTime, rule.offsetMinutes);
  }

  /// Syncs enabled rules with the platform notification queue.
  Future<void> syncAll(List<ReminderRule> rules, MorningPlan plan) async {
    // Hook for flutter_local_notifications / WorkManager on mobile.
    for (final rule in rules) {
      if (rule.enabled) {
        resolveTriggerTime(rule, plan);
      }
    }
  }
}
