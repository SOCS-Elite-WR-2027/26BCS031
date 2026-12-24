import 'package:material_ui/material_ui.dart';
import 'package:morning_momentum/app/state/app_state_scope.dart';
import 'package:morning_momentum/core/models/reminder_rule.dart';
import 'package:morning_momentum/core/theme/app_tokens.dart';
import 'package:morning_momentum/features/reminders/widgets/reminder_rule_tile.dart';
import 'package:morning_momentum/shared/widgets/section_header.dart';

/// Screen for configuring anchor-relative morning reminders.
class RemindersScreen extends StatelessWidget {
  const RemindersScreen({super.key});

  Future<void> _showAddReminderDialog(BuildContext context) async {
    final controller = AppStateScope.of(context);
    final titleController = TextEditingController();
    var anchor = ReminderAnchor.leaveDoor;
    var offset = -5;

    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: const Text('New reminder rule'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: titleController,
                    decoration: const InputDecoration(
                      labelText: 'Reminder label',
                      hintText: 'e.g. Shoes & coat check',
                    ),
                  ),
                  const SizedBox(height: AppTokens.spaceMd),
                  DropdownButtonFormField<ReminderAnchor>(
                    initialValue: anchor,
                    decoration: const InputDecoration(labelText: 'Anchor'),
                    items: ReminderAnchor.values
                        .map(
                          (a) => DropdownMenuItem(value: a, child: Text(a.label)),
                        )
                        .toList(),
                    onChanged: (value) {
                      if (value != null) setState(() => anchor = value);
                    },
                  ),
                  const SizedBox(height: AppTokens.spaceMd),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Offset (min)'),
                      Text(offset == 0 ? 'At anchor' : '$offset min'),
                    ],
                  ),
                  Slider(
                    value: offset.toDouble(),
                    min: -30,
                    max: 15,
                    divisions: 9,
                    onChanged: (v) => setState(() => offset = v.round()),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(),
                  child: const Text('Cancel'),
                ),
                FilledButton(
                  onPressed: () {
                    final title = titleController.text.trim();
                    if (title.isEmpty) return;
                    controller.addReminderRule(
                      title: title,
                      anchor: anchor,
                      offsetMinutes: offset,
                    );
                    Navigator.of(dialogContext).pop();
                  },
                  child: const Text('Save'),
                ),
              ],
            );
          },
        );
      },
    );
    titleController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = AppStateScope.of(context);
    final rules = controller.reminderRules;

    return ListView(
      padding: const EdgeInsets.all(AppTokens.spaceMd),
      children: [
        SectionHeader(
          title: 'Milestone reminders',
          subtitle: 'Auto-adjust when your arrival or prep time changes',
          trailing: FilledButton.tonalIcon(
            onPressed: () => _showAddReminderDialog(context),
            icon: const Icon(Icons.add_alert_rounded),
            label: const Text('New rule'),
          ),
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
