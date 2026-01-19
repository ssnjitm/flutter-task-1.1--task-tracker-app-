class Task {
  final int id;
  final String title;
  final String description;
  final DateTime createdAt;
  final bool isCompleted;
  DateTime? completedAt;

  Task({
    required this.id,
    required this.title,
    this.description = '',
    required this.createdAt,
    this.isCompleted = false,
    this.completedAt,
  });

  Task copyWith({
    int? id,
    String? title,
    String? description,
    DateTime? createdAt,
    bool? isCompleted,
    DateTime? completedAt,
  }) {
    final newCompletedAt = isCompleted == true && !this.isCompleted
        ? DateTime.now()
        : isCompleted == false
            ? null
            : completedAt ?? this.completedAt;

    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
      isCompleted: isCompleted ?? this.isCompleted,
      completedAt: newCompletedAt,
    );
  }

  String get status => isCompleted ? 'Completed' : 'In Progress';
}