import 'package:material_ui/material_ui.dart';
import 'package:morning_momentum/core/models/reminder_rule.dart';
import 'package:morning_momentum/core/theme/app_tokens.dart';
import 'package:morning_momentum/core/utils/time_math.dart';

/// Displays a reminder rule, its resolved trigger time, and an enable switch.
class ReminderRuleTile extends StatelessWidget {
  const ReminderRuleTile({
    super.key,
    required this.rule,
    required this.resolvedTime,
    required this.onChanged,
  });

  final ReminderRule rule;
  final TimeOfDay resolvedTime;
  final ValueChanged<bool> onChanged;

  String _offsetDescription() {
    if (rule.offsetMinutes == 0) return 'At ${rule.anchor.label.toLowerCase()}';
    if (rule.offsetMinutes < 0) {
      return '${rule.offsetMinutes.abs()}m before ${rule.anchor.label.toLowerCase()}';
    }
    return '${rule.offsetMinutes}m after ${rule.anchor.label.toLowerCase()}';
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Card(
        child: SwitchListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: AppTokens.spaceMd,
            vertical: 4,
          ),
          value: rule.enabled,
          onChanged: onChanged,
          secondary: AnimatedContainer(
            duration: AppTokens.animFast,
            curve: AppTokens.animCurve,
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: rule.enabled
                  ? colorScheme.primaryContainer
                  : colorScheme.secondaryContainer,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              rule.enabled
                  ? Icons.notifications_active_rounded
                  : Icons.notifications_off_outlined,
              size: 20,
              color: rule.enabled
                  ? colorScheme.primary
                  : colorScheme.onSurfaceVariant,
            ),
          ),
          title: Text(
            rule.title,
            style: textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
          ),
          subtitle: Text(
            '${TimeMath.format12h(resolvedTime)}  •  ${_offsetDescription()}',
            style: textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ),
      ),
    );
  }
}
