class Task {
  final String id;
  final String title;
  final String course;
  final String deadline;
  final bool isCompleted;

  const Task({
    required this.id,
    required this.title,
    required this.course,
    required this.deadline,
    this.isCompleted = false,
  });

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'] as String,
      title: json['title'] as String,
      course: json['course'] as String,
      deadline: json['deadline'] as String,
      isCompleted: json['isCompleted'] as bool? ?? false,
    );
  }

  Task copyWith({
    String? id,
    String? title,
    String? course,
    String? deadline,
    bool? isCompleted,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      course: course ?? this.course,
      deadline: deadline ?? this.deadline,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
