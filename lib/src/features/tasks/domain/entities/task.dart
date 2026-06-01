class Task {
  const Task({
    required this.id,
    required this.title,
    required this.description,
    required this.isDone,
  });

  final int id;
  final String title;
  final String description;
  final bool isDone;

  Task copyWith({int? id, String? title, String? description, bool? isDone}) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      isDone: isDone ?? this.isDone,
    );
  }
}
