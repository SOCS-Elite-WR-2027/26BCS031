import 'package:material_ui/material_ui.dart';
import 'package:morning_momentum/core/models/prep_step.dart';
import 'package:morning_momentum/core/theme/app_tokens.dart';

/// Bottom sheet for adding a new morning preparation step.
class AddPrepStepSheet extends StatefulWidget {
  const AddPrepStepSheet({
    super.key,
    required this.onSubmit,
  });

  final void Function(String title, int durationMinutes, PrepCategory category)
      onSubmit;

  @override
  State<AddPrepStepSheet> createState() => _AddPrepStepSheetState();
}

class _AddPrepStepSheetState extends State<AddPrepStepSheet> {
  final _titleController = TextEditingController();
  int _durationMinutes = 10;
  PrepCategory _category = PrepCategory.logistics;

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  void _save() {
    final title = _titleController.text.trim();
    if (title.isEmpty) return;
    widget.onSubmit(title, _durationMinutes, _category);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppTokens.spaceMd,
        AppTokens.spaceLg,
        AppTokens.spaceMd,
        bottomInset + AppTokens.spaceLg,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Add preparation step',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: AppTokens.spaceMd),
          TextField(
            controller: _titleController,
            autofocus: true,
            textInputAction: TextInputAction.done,
            decoration: const InputDecoration(
              labelText: 'Step name',
              hintText: 'e.g. Pack gym bag',
            ),
            onSubmitted: (_) => _save(),
          ),
          const SizedBox(height: AppTokens.spaceMd),
          DropdownButtonFormField<PrepCategory>(
            initialValue: _category,
            decoration: const InputDecoration(labelText: 'Category'),
            items: PrepCategory.values
                .map((c) => DropdownMenuItem(value: c, child: Text(c.label)))
                .toList(),
            onChanged: (value) {
              if (value != null) setState(() => _category = value);
            },
          ),
          const SizedBox(height: AppTokens.spaceMd),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Duration'),
              Text(
                '$_durationMinutes min',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
            ],
          ),
          Slider(
            value: _durationMinutes.toDouble(),
            min: 5,
            max: 60,
            divisions: 11,
            onChanged: (v) => setState(() => _durationMinutes = v.round()),
          ),
          const SizedBox(height: AppTokens.spaceSm),
          FilledButton(
            onPressed: _save,
            child: const Text('Add to morning schedule'),
          ),
        ],
      ),
    );
  }
}
