import 'package:material_ui/material_ui.dart';
import 'package:morning_momentum/app/state/app_state_scope.dart';
import 'package:morning_momentum/core/models/prep_step.dart';
import 'package:morning_momentum/core/models/reminder_rule.dart';
import 'package:morning_momentum/core/theme/app_tokens.dart';
import 'package:morning_momentum/shared/widgets/section_header.dart';

/// Dedicated Create tab for adding prep steps, reminders, or departure logs.
class CreateScreen extends StatefulWidget {
  const CreateScreen({super.key});

  @override
  State<CreateScreen> createState() => _CreateScreenState();
}

class _CreateScreenState extends State<CreateScreen> {
  final _stepTitleController = TextEditingController();
  int _stepDuration = 10;
  PrepCategory _stepCategory = PrepCategory.logistics;

  @override
  void dispose() {
    _stepTitleController.dispose();
    super.dispose();
  }

  void _submitPrepStep() {
    final title = _stepTitleController.text.trim();
    if (title.isEmpty) return;

    AppStateScope.of(context).addPrepStep(
      title: title,
      durationMinutes: _stepDuration,
      category: _stepCategory,
    );
    _stepTitleController.clear();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Added "$title" to your morning plan')),
    );
  }

  Future<void> _createReminder() async {
    final controller = AppStateScope.of(context);
    final titleController = TextEditingController();
    var anchor = ReminderAnchor.leaveDoor;
    var offset = -5;

    final saved = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Create reminder'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: titleController,
                    decoration: const InputDecoration(
                      labelText: 'Reminder label',
                      hintText: 'e.g. Grab keys & water',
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
                      if (value != null) setDialogState(() => anchor = value);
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
                    onChanged: (v) => setDialogState(() => offset = v.round()),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(false),
                  child: const Text('Cancel'),
                ),
                FilledButton(
                  onPressed: () {
                    if (titleController.text.trim().isEmpty) return;
                    controller.addReminderRule(
                      title: titleController.text.trim(),
                      anchor: anchor,
                      offsetMinutes: offset,
                    );
                    Navigator.of(dialogContext).pop(true);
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
    if (saved == true && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Reminder rule created')),
      );
    }
  }

  Future<void> _logDeparture() async {
    final controller = AppStateScope.of(context);
    final picked = await showTimePicker(
      context: context,
      initialTime: controller.plan.leaveDoorTime,
      helpText: 'Actual departure time',
    );
    if (picked == null || !mounted) return;
    controller.logDeparture(actualDeparture: picked);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Departure logged to Reports')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return ListView(
      padding: const EdgeInsets.all(AppTokens.spaceMd),
      children: [
        const SectionHeader(
          title: 'Create preparation step',
          subtitle: 'Automatically updates your backward wake-up time',
        ),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppTokens.spaceMd),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  controller: _stepTitleController,
                  textInputAction: TextInputAction.done,
                  decoration: const InputDecoration(
                    labelText: 'Step name',
                    hintText: 'e.g. Pack laptop & charger',
                  ),
                  onSubmitted: (_) => _submitPrepStep(),
                ),
                const SizedBox(height: AppTokens.spaceMd),
                DropdownButtonFormField<PrepCategory>(
                  initialValue: _stepCategory,
                  decoration: const InputDecoration(labelText: 'Category'),
                  items: PrepCategory.values
                      .map(
                        (c) => DropdownMenuItem(value: c, child: Text(c.label)),
                      )
                      .toList(),
                  onChanged: (value) {
                    if (value != null) setState(() => _stepCategory = value);
                  },
                ),
                const SizedBox(height: AppTokens.spaceMd),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Duration'),
                    Text(
                      '$_stepDuration min',
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: colorScheme.primary,
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
                    ),
                  ],
                ),
                Slider(
                  value: _stepDuration.toDouble(),
                  min: 5,
                  max: 60,
                  divisions: 11,
                  onChanged: (v) => setState(() => _stepDuration = v.round()),
                ),
                const SizedBox(height: AppTokens.spaceSm),
                FilledButton.icon(
                  onPressed: _submitPrepStep,
                  icon: const Icon(Icons.add_rounded),
                  label: const Text('Add to morning plan'),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppTokens.spaceLg),
        const SectionHeader(
          title: 'Quick actions',
          subtitle: 'Create reminders or log today’s departure',
        ),
        Row(
          children: [
            Expanded(
              child: _QuickActionCard(
                icon: Icons.notifications_active_rounded,
                title: 'New reminder',
                subtitle: 'Anchor alert',
                onTap: _createReminder,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _QuickActionCard(
                icon: Icons.add_task_rounded,
                title: 'Log departure',
                subtitle: 'Track punctuality',
                onTap: _logDeparture,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  const _QuickActionCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(AppTokens.radiusMd),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppTokens.spaceMd),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: colorScheme.primary),
              ),
              const SizedBox(height: 12),
              Text(
                title,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
              Text(
                subtitle,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
