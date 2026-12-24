/// Categories for morning preparation tasks.
enum PrepCategory {
  hygiene('Hygiene'),
  nutrition('Nutrition'),
  mindset('Mindset'),
  logistics('Logistics');

  const PrepCategory(this.label);
  final String label;
}

/// A single step in the user's morning preparation schedule.
class PrepStep {
  const PrepStep({
    required this.id,
    required this.title,
    required this.durationMinutes,
    required this.category,
    this.isCompleted = false,
  });

  final String id;
  final String title;
  final int durationMinutes;
  final PrepCategory category;
  final bool isCompleted;

  PrepStep copyWith({
    String? id,
    String? title,
    int? durationMinutes,
    PrepCategory? category,
    bool? isCompleted,
  }) {
    return PrepStep(
      id: id ?? this.id,
      title: title ?? this.title,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      category: category ?? this.category,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
