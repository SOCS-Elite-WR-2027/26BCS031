import 'package:material_ui/material_ui.dart';
import 'package:morning_momentum/core/theme/app_tokens.dart';

/// Soft-blue summary card displaying current on-time streak and punctuality rate.
class StreakSummaryCard extends StatelessWidget {
  const StreakSummaryCard({
    super.key,
    required this.streakDays,
    required this.onTimeRate,
    required this.totalLogs,
  });

  final int streakDays;
  final double onTimeRate;
  final int totalLogs;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final pct = (onTimeRate * 100).round();

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [const Color(0xFF1E3A8A), const Color(0xFF1E293B)]
              : [const Color(0xFFEFF6FF), const Color(0xFFDBEAFE)],
        ),
        borderRadius: BorderRadius.circular(AppTokens.radiusLg),
        border: Border.all(
          color: isDark ? colorScheme.outlineVariant : AppTokens.paleBlueBorder,
        ),
      ),
      padding: const EdgeInsets.all(AppTokens.spaceLg),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'On-time streak',
                  style: textTheme.labelLarge?.copyWith(
                    color: colorScheme.onPrimaryContainer,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: AppTokens.spaceXs),
                AnimatedSwitcher(
                  duration: AppTokens.animMedium,
                  child: Text(
                    '$streakDays ${streakDays == 1 ? 'day' : 'days'}',
                    key: ValueKey(streakDays),
                    style: textTheme.headlineMedium?.copyWith(
                      color: colorScheme.onPrimaryContainer,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.5,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '$pct% on-time across $totalLogs mornings',
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onPrimaryContainer.withValues(alpha: 0.85),
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: colorScheme.surface,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Icon(
              Icons.local_fire_department_rounded,
              size: 30,
              color: colorScheme.primary,
            ),
          ),
        ],
      ),
    );
  }
}
