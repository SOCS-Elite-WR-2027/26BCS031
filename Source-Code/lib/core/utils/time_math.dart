import 'package:material_ui/material_ui.dart';

/// Pure time-math utilities for backward planning and punctuality calculations.
abstract final class TimeMath {
  /// Converts [TimeOfDay] to total minutes since midnight (0..1439).
  static int toMinutes(TimeOfDay time) => time.hour * 60 + time.minute;

  /// Converts minutes since midnight (wrapping around 24h) into [TimeOfDay].
  static TimeOfDay fromMinutes(int totalMinutes) {
    final normalized = ((totalMinutes % 1440) + 1440) % 1440;
    return TimeOfDay(hour: normalized ~/ 60, minute: normalized % 60);
  }

  /// Subtracts [minutes] from [time], wrapping cleanly across midnight.
  static TimeOfDay subtractMinutes(TimeOfDay time, int minutes) {
    return fromMinutes(toMinutes(time) - minutes);
  }

  /// Adds [minutes] to [time], wrapping cleanly across midnight.
  static TimeOfDay addMinutes(TimeOfDay time, int minutes) {
    return fromMinutes(toMinutes(time) + minutes);
  }

  /// Formats [TimeOfDay] in 12-hour clock format (e.g. "7:15 AM").
  static String format12h(TimeOfDay time) {
    final period = time.hour >= 12 ? 'PM' : 'AM';
    final hour12 = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final minuteStr = time.minute.toString().padLeft(2, '0');
    return '$hour12:$minuteStr $period';
  }

  /// Formats a duration in minutes into a compact human string (e.g. "1h 15m").
  static String formatDuration(int minutes) {
    if (minutes <= 0) return '0m';
    final hours = minutes ~/ 60;
    final mins = minutes % 60;
    if (hours == 0) return '${mins}m';
    if (mins == 0) return '${hours}h';
    return '${hours}h ${mins}m';
  }

  /// Signed minute difference: positive means late, negative/zero means early/on-time.
  static int departureDeltaMinutes({
    required TimeOfDay plannedDeparture,
    required TimeOfDay actualDeparture,
  }) {
    var diff = toMinutes(actualDeparture) - toMinutes(plannedDeparture);
    if (diff > 720) diff -= 1440;
    if (diff < -720) diff += 1440;
    return diff;
  }
}
