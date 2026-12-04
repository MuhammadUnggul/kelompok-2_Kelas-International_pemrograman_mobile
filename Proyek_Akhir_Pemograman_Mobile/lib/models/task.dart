class Task {
  final String id;
  final String title;
  final String description;
  final String ownerId;
  final bool isDone;
  final DateTime createdAt;

  Task({
    this.id = '',
    required this.title,
    this.description = '',
    required this.ownerId,
    this.isDone = false,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toMap() => {
        'title': title,
        'description': description,
        'ownerId': ownerId,
        'isDone': isDone,
        'createdAt': createdAt.millisecondsSinceEpoch,
      };

  factory Task.fromMap(String id, Map<String, dynamic> m) => Task(
        id: id,
        title: m['title'] ?? '',
        description: m['description'] ?? '',
        ownerId: m['ownerId'] ?? '',
        isDone: m['isDone'] ?? false,
        createdAt: DateTime.fromMillisecondsSinceEpoch(m['createdAt'] ?? 0),
      );
}