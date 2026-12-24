import 'package:material_ui/material_ui.dart';
import 'package:morning_momentum/core/models/morning_plan.dart';
import 'package:morning_momentum/core/models/prep_step.dart';
import 'package:morning_momentum/core/models/punctuality_entry.dart';
import 'package:morning_momentum/core/models/reminder_rule.dart';

/// Persistence contract so local storage (SharedPreferences, SQLite, etc.)
/// can be swapped without changing feature controllers.
abstract class StorageService {
  MorningPlan loadPlan();
  void savePlan(MorningPlan plan);

  List<PrepStep> loadPrepSteps();
  void savePrepSteps(List<PrepStep> steps);

  List<ReminderRule> loadReminderRules();
  void saveReminderRules(List<ReminderRule> rules);

  List<PunctualityEntry> loadPunctualityEntries();
  void savePunctualityEntries(List<PunctualityEntry> entries);
}

/// Offline-first in-memory store seeded with realistic morning defaults.
class InMemoryStorageService implements StorageService {
  MorningPlan _plan = const MorningPlan(
    id: 'weekday-default',
    label: 'Weekday Office',
    targetArrival: TimeOfDay(hour: 9, minute: 0),
    commuteMinutes: 30,
    bufferMinutes: 10,
    totalPrepMinutes: 50,
  );

  List<PrepStep> _steps = const [
    PrepStep(
      id: 'step-1',
      title: 'Hydrate & stretch',
      durationMinutes: 10,
      category: PrepCategory.mindset,
    ),
    PrepStep(
      id: 'step-2',
      title: 'Shower & get dressed',
      durationMinutes: 20,
      category: PrepCategory.hygiene,
    ),
    PrepStep(
      id: 'step-3',
      title: 'Breakfast & coffee',
      durationMinutes: 15,
      category: PrepCategory.nutrition,
    ),
    PrepStep(
      id: 'step-4',
      title: 'Pack bag & keys check',
      durationMinutes: 5,
      category: PrepCategory.logistics,
    ),
  ];

  List<ReminderRule> _rules = const [
    ReminderRule(
      id: 'rem-1',
      title: 'Wake-up chime',
      anchor: ReminderAnchor.wakeUp,
      offsetMinutes: 0,
    ),
    ReminderRule(
      id: 'rem-2',
      title: '10-minute door warning',
      anchor: ReminderAnchor.leaveDoor,
      offsetMinutes: -10,
    ),
    ReminderRule(
      id: 'rem-3',
      title: 'Leave now!',
      anchor: ReminderAnchor.leaveDoor,
      offsetMinutes: 0,
    ),
  ];

  List<PunctualityEntry> _entries = [
    PunctualityEntry(
      id: 'log-1',
      date: DateTime(2026, 12, 23),
      plannedDeparture: const TimeOfDay(hour: 8, minute: 20),
      actualDeparture: const TimeOfDay(hour: 8, minute: 17),
      note: 'Bag packed the night before',
    ),
    PunctualityEntry(
      id: 'log-2',
      date: DateTime(2026, 12, 22),
      plannedDeparture: const TimeOfDay(hour: 8, minute: 20),
      actualDeparture: const TimeOfDay(hour: 8, minute: 20),
      note: 'Smooth morning',
    ),
    PunctualityEntry(
      id: 'log-3',
      date: DateTime(2026, 12, 21),
      plannedDeparture: const TimeOfDay(hour: 8, minute: 20),
      actualDeparture: const TimeOfDay(hour: 8, minute: 24),
      note: 'Looked for keys',
    ),
  ];

  @override
  MorningPlan loadPlan() => _plan;

  @override
  void savePlan(MorningPlan plan) => _plan = plan;

  @override
  List<PrepStep> loadPrepSteps() => List<PrepStep>.from(_steps);

  @override
  void savePrepSteps(List<PrepStep> steps) => _steps = List<PrepStep>.from(steps);

  @override
  List<ReminderRule> loadReminderRules() => List<ReminderRule>.from(_rules);

  @override
  void saveReminderRules(List<ReminderRule> rules) =>
      _rules = List<ReminderRule>.from(rules);

  @override
  List<PunctualityEntry> loadPunctualityEntries() =>
      List<PunctualityEntry>.from(_entries);

  @override
  void savePunctualityEntries(List<PunctualityEntry> entries) =>
      _entries = List<PunctualityEntry>.from(entries);
}
