/// Anchor point from which a reminder offset is calculated.
enum ReminderAnchor {
  wakeUp('Wake-up'),
  leaveDoor('Leave door'),
  targetArrival('Target arrival');

  const ReminderAnchor(this.label);
  final String label;
}

/// A configurable reminder rule tied to a morning milestone.
class ReminderRule {
  const ReminderRule({
    required this.id,
    required this.title,
    required this.anchor,
    required this.offsetMinutes,
    this.enabled = true,
  });

  final String id;
  final String title;
  final ReminderAnchor anchor;

  /// Minutes before the anchor (negative) or after (positive).
  final int offsetMinutes;
  final bool enabled;

  ReminderRule copyWith({
    String? id,
    String? title,
    ReminderAnchor? anchor,
    int? offsetMinutes,
    bool? enabled,
  }) {
    return ReminderRule(
      id: id ?? this.id,
      title: title ?? this.title,
      anchor: anchor ?? this.anchor,
      offsetMinutes: offsetMinutes ?? this.offsetMinutes,
      enabled: enabled ?? this.enabled,
    );
  }
}
