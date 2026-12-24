import 'package:material_ui/material_ui.dart';
import 'package:morning_momentum/core/utils/time_math.dart';

/// Represents a user's backward-planned morning anchor and travel parameters.
class MorningPlan {
  const MorningPlan({
    required this.id,
    required this.label,
    required this.targetArrival,
    required this.commuteMinutes,
    required this.bufferMinutes,
    required this.totalPrepMinutes,
  });

  final String id;
  final String label;
  final TimeOfDay targetArrival;
  final int commuteMinutes;
  final int bufferMinutes;
  final int totalPrepMinutes;

  /// Time the user must leave the door to arrive on time with buffer.
  TimeOfDay get leaveDoorTime => TimeMath.subtractMinutes(
        targetArrival,
        commuteMinutes + bufferMinutes,
      );

  /// Time the user must wake up to complete all preparation steps.
  TimeOfDay get wakeUpTime => TimeMath.subtractMinutes(
        leaveDoorTime,
        totalPrepMinutes,
      );

  /// Total backward lead time in minutes before [targetArrival].
  int get totalLeadMinutes => totalPrepMinutes + commuteMinutes + bufferMinutes;

  MorningPlan copyWith({
    String? id,
    String? label,
    TimeOfDay? targetArrival,
    int? commuteMinutes,
    int? bufferMinutes,
    int? totalPrepMinutes,
  }) {
    return MorningPlan(
      id: id ?? this.id,
      label: label ?? this.label,
      targetArrival: targetArrival ?? this.targetArrival,
      commuteMinutes: commuteMinutes ?? this.commuteMinutes,
      bufferMinutes: bufferMinutes ?? this.bufferMinutes,
      totalPrepMinutes: totalPrepMinutes ?? this.totalPrepMinutes,
    );
  }
}
