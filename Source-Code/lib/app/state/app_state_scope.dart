import 'package:material_ui/material_ui.dart';
import 'package:morning_momentum/core/models/morning_plan.dart';
import 'package:morning_momentum/core/models/prep_step.dart';
import 'package:morning_momentum/core/models/punctuality_entry.dart';
import 'package:morning_momentum/core/models/reminder_rule.dart';
import 'package:morning_momentum/core/services/reminder_scheduler.dart';
import 'package:morning_momentum/core/services/storage_service.dart';

/// Coordinates Morning Momentum's offline-first state across all 4 features.
class AppController extends ChangeNotifier {
  AppController({
    required this.storage,
    ReminderScheduler? scheduler,
  }) : _scheduler = scheduler ?? ReminderScheduler() {
    _steps = storage.loadPrepSteps();
    _plan = storage.loadPlan().copyWith(
          totalPrepMinutes: _sumPrepMinutes(_steps),
        );
    _rules = storage.loadReminderRules();
    _entries = storage.loadPunctualityEntries();
  }

  final StorageService storage;
  final ReminderScheduler _scheduler;

  late MorningPlan _plan;
  late List<PrepStep> _steps;
  late List<ReminderRule> _rules;
  late List<PunctualityEntry> _entries;

  MorningPlan get plan => _plan;
  List<PrepStep> get prepSteps => List.unmodifiable(_steps);
  List<ReminderRule> get reminderRules => List.unmodifiable(_rules);
  List<PunctualityEntry> get punctualityEntries => List.unmodifiable(_entries);

  int get completedPrepCount => _steps.where((s) => s.isCompleted).length;

  int get currentStreak {
    var streak = 0;
    for (final entry in _entries) {
      if (entry.isOnTime) {
        streak++;
      } else {
        break;
      }
    }
    return streak;
  }

  double get onTimeRate {
    if (_entries.isEmpty) return 1.0;
    final onTime = _entries.where((e) => e.isOnTime).length;
    return onTime / _entries.length;
  }

  void updateTargetArrival(TimeOfDay arrival) {
    _plan = _plan.copyWith(targetArrival: arrival);
    _persistPlanAndSync();
  }

  void updateCommuteMinutes(int minutes) {
    _plan = _plan.copyWith(commuteMinutes: minutes.clamp(0, 180));
    _persistPlanAndSync();
  }

  void updateBufferMinutes(int minutes) {
    _plan = _plan.copyWith(bufferMinutes: minutes.clamp(0, 90));
    _persistPlanAndSync();
  }

  void togglePrepStep(String id) {
    _steps = _steps
        .map((s) => s.id == id ? s.copyWith(isCompleted: !s.isCompleted) : s)
        .toList();
    storage.savePrepSteps(_steps);
    notifyListeners();
  }

  void addPrepStep({
    required String title,
    required int durationMinutes,
    required PrepCategory category,
  }) {
    final newStep = PrepStep(
      id: 'step-${DateTime.now().microsecondsSinceEpoch}',
      title: title.trim(),
      durationMinutes: durationMinutes.clamp(1, 180),
      category: category,
    );
    _steps = [..._steps, newStep];
    storage.savePrepSteps(_steps);
    _plan = _plan.copyWith(totalPrepMinutes: _sumPrepMinutes(_steps));
    _persistPlanAndSync();
  }

  void removePrepStep(String id) {
    _steps = _steps.where((s) => s.id != id).toList();
    storage.savePrepSteps(_steps);
    _plan = _plan.copyWith(totalPrepMinutes: _sumPrepMinutes(_steps));
    _persistPlanAndSync();
  }

  void toggleReminderRule(String id, bool enabled) {
    _rules = _rules
        .map((r) => r.id == id ? r.copyWith(enabled: enabled) : r)
        .toList();
    storage.saveReminderRules(_rules);
    _scheduler.syncAll(_rules, _plan);
    notifyListeners();
  }

  void addReminderRule({
    required String title,
    required ReminderAnchor anchor,
    required int offsetMinutes,
  }) {
    final rule = ReminderRule(
      id: 'rem-${DateTime.now().microsecondsSinceEpoch}',
      title: title.trim(),
      anchor: anchor,
      offsetMinutes: offsetMinutes,
    );
    _rules = [..._rules, rule];
    storage.saveReminderRules(_rules);
    _scheduler.syncAll(_rules, _plan);
    notifyListeners();
  }

  TimeOfDay resolveReminderTime(ReminderRule rule) {
    return _scheduler.resolveTriggerTime(rule, _plan);
  }

  void logDeparture({
    required TimeOfDay actualDeparture,
    String? note,
  }) {
    final entry = PunctualityEntry(
      id: 'log-${DateTime.now().microsecondsSinceEpoch}',
      date: DateTime.now(),
      plannedDeparture: _plan.leaveDoorTime,
      actualDeparture: actualDeparture,
      note: note?.trim().isEmpty == true ? null : note?.trim(),
    );
    _entries = [entry, ..._entries];
    storage.savePunctualityEntries(_entries);
    notifyListeners();
  }

  void _persistPlanAndSync() {
    storage.savePlan(_plan);
    _scheduler.syncAll(_rules, _plan);
    notifyListeners();
  }

  static int _sumPrepMinutes(List<PrepStep> steps) {
    return steps.fold(0, (sum, step) => sum + step.durationMinutes);
  }
}

/// Exposes [AppController] down the widget tree.
class AppStateScope extends InheritedNotifier<AppController> {
  const AppStateScope({
    super.key,
    required AppController controller,
    required super.child,
  }) : super(notifier: controller);

  static AppController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppStateScope>();
    assert(scope != null, 'No AppStateScope found in context');
    return scope!.notifier!;
  }
}
