import 'package:material_ui/material_ui.dart';
import 'package:morning_momentum/app/state/app_state_scope.dart';
import 'package:morning_momentum/core/theme/app_tokens.dart';
import 'package:morning_momentum/core/utils/time_math.dart';
import 'package:morning_momentum/features/reminders/widgets/reminder_rule_tile.dart';
import 'package:morning_momentum/shared/widgets/section_header.dart';

/// Profile tab for personal routine preferences, theme, and reminder rules.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    super.key,
    required this.themeMode,
    required this.onToggleTheme,
  });

  final ThemeMode themeMode;
  final VoidCallback onToggleTheme;

  @override
  Widget build(BuildContext context) {
    final controller = AppStateScope.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = themeMode == ThemeMode.dark;
    final rules = controller.reminderRules;

    return ListView(
      padding: const EdgeInsets.all(AppTokens.spaceMd),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppTokens.spaceLg),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: colorScheme.primaryContainer,
                  child: Icon(
                    Icons.person_rounded,
                    size: 30,
                    color: colorScheme.primary,
                  ),
                ),
                const SizedBox(width: AppTokens.spaceMd),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        controller.plan.label,
                        style: textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Wake ${TimeMath.format12h(controller.plan.wakeUpTime)} • '
                        'Arrive ${TimeMath.format12h(controller.plan.targetArrival)}',
                        style: textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppTokens.spaceLg),
        const SectionHeader(
          title: 'Appearance',
          subtitle: 'Choose your preferred workspace theme',
        ),
        Card(
          child: SwitchListTile(
            value: isDark,
            onChanged: (_) => onToggleTheme(),
            secondary: Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                isDark ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
                color: colorScheme.primary,
              ),
            ),
            title: Text(
              'Dark mode',
              style: textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
            ),
            subtitle: Text(
              isDark ? 'Slate navy theme active' : 'Soft blue & white theme active',
            ),
          ),
        ),
        const SizedBox(height: AppTokens.spaceLg),
        const SectionHeader(
          title: 'Milestone reminders',
          subtitle: 'Auto-adjust when your arrival or prep time changes',
        ),
        for (final rule in rules)
          ReminderRuleTile(
            rule: rule,
            resolvedTime: controller.resolveReminderTime(rule),
            onChanged: (enabled) => controller.toggleReminderRule(rule.id, enabled),
          ),
      ],
    );
  }
}
