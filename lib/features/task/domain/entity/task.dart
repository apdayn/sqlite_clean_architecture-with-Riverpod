class Task {
  final int? id;
  final String title;
  final String description;
  final bool isDone;
  final DateTime createdAt;

  Task({
    this.id,
    required this.title,
    required this.description,
    required this.isDone,
    required this.createdAt,
  });
}
