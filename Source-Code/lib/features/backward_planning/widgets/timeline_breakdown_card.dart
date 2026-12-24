import 'package:material_ui/material_ui.dart';
import 'package:morning_momentum/core/models/morning_plan.dart';
import 'package:morning_momentum/core/theme/app_tokens.dart';
import 'package:morning_momentum/core/utils/time_math.dart';

/// Displays the reverse-calculated blocks from wake-up to target arrival.
class TimelineBreakdownCard extends StatelessWidget {
  const TimelineBreakdownCard({
    super.key,
    required this.plan,
  });

  final MorningPlan plan;

  @override
  Widget build(BuildContext context) {
    final blocks = [
      _TimelineItem(
        icon: Icons.alarm_rounded,
        title: 'Wake up & start prep',
        time: TimeMath.format12h(plan.wakeUpTime),
        duration: TimeMath.formatDuration(plan.totalPrepMinutes),
      ),
      _TimelineItem(
        icon: Icons.door_front_door_rounded,
        title: 'Leave the door',
        time: TimeMath.format12h(plan.leaveDoorTime),
        duration: '${TimeMath.formatDuration(plan.commuteMinutes)} commute',
      ),
      _TimelineItem(
        icon: Icons.shield_rounded,
        title: 'Buffer & settle in',
        time: TimeMath.format12h(
          TimeMath.subtractMinutes(plan.targetArrival, plan.bufferMinutes),
        ),
        duration: '${TimeMath.formatDuration(plan.bufferMinutes)} cushion',
      ),
      _TimelineItem(
        icon: Icons.flag_rounded,
        title: 'Target arrival',
        time: TimeMath.format12h(plan.targetArrival),
        duration: 'On time',
      ),
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppTokens.spaceMd),
        child: Column(
          children: [
            for (var i = 0; i < blocks.length; i++) ...[
              _TimelineRow(item: blocks[i], isLast: i == blocks.length - 1),
              if (i < blocks.length - 1) const SizedBox(height: 12),
            ],
          ],
        ),
      ),
    );
  }
}

class _TimelineItem {
  const _TimelineItem({
    required this.icon,
    required this.title,
    required this.time,
    required this.duration,
  });

  final IconData icon;
  final String title;
  final String time;
  final String duration;
}

class _TimelineRow extends StatelessWidget {
  const _TimelineRow({required this.item, required this.isLast});

  final _TimelineItem item;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: isLast
                ? colorScheme.primary.withValues(alpha: 0.14)
                : colorScheme.secondaryContainer,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            item.icon,
            size: 18,
            color: isLast ? colorScheme.primary : colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(width: AppTokens.spaceMd),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.title,
                style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
              Text(
                item.duration,
                style: textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        AnimatedSwitcher(
          duration: AppTokens.animFast,
          child: Text(
            item.time,
            key: ValueKey(item.time),
            style: textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ),
      ],
    );
  }
}
