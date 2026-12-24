import 'package:material_ui/material_ui.dart';
import 'package:morning_momentum/core/utils/time_math.dart';

/// A logged morning departure used for punctuality tracking and streaks.
class PunctualityEntry {
  const PunctualityEntry({
    required this.id,
    required this.date,
    required this.plannedDeparture,
    required this.actualDeparture,
    this.note,
  });

  final String id;
  final DateTime date;
  final TimeOfDay plannedDeparture;
  final TimeOfDay actualDeparture;
  final String? note;

  /// Minutes late (> 0) or early/on-time (<= 0).
  int get deltaMinutes => TimeMath.departureDeltaMinutes(
        plannedDeparture: plannedDeparture,
        actualDeparture: actualDeparture,
      );

  bool get isOnTime => deltaMinutes <= 0;
}
