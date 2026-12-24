import 'package:material_ui/material_ui.dart';
import 'package:morning_momentum/core/models/punctuality_entry.dart';
import 'package:morning_momentum/core/theme/app_tokens.dart';
import 'package:morning_momentum/core/utils/time_math.dart';

/// Displays a single logged morning departure with delta badge.
class PunctualityLogTile extends StatelessWidget {
  const PunctualityLogTile({
    super.key,
    required this.entry,
  });

  final PunctualityEntry entry;

  @override
  Widget build(BuildContext context) {
    final delta = entry.deltaMinutes;
    final badgeColor = delta <= 0
        ? AppTokens.onTimeGreen
        : (delta <= 5 ? AppTokens.warningAmber : AppTokens.lateRed);
    final badgeText = delta == 0
        ? 'On time'
        : (delta < 0 ? '${delta.abs()}m early' : '+${delta}m late');

    final dateLabel =
        '${entry.date.year}-${entry.date.month.toString().padLeft(2, '0')}-${entry.date.day.toString().padLeft(2, '0')}';

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Card(
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: AppTokens.spaceMd,
            vertical: 4,
          ),
          leading: Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: badgeColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              entry.isOnTime ? Icons.check_rounded : Icons.schedule_rounded,
              color: badgeColor,
            ),
          ),
          title: Text(
            'Left ${TimeMath.format12h(entry.actualDeparture)} '
            '(plan ${TimeMath.format12h(entry.plannedDeparture)})',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
          ),
          subtitle: Text(
            entry.note != null ? '$dateLabel  •  ${entry.note}' : dateLabel,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
          trailing: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 6,
            ),
            decoration: BoxDecoration(
              color: badgeColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              badgeText,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: badgeColor,
                    fontWeight: FontWeight.w700,
                  ),
            ),
          ),
        ),
      ),
    );
  }
}
