class Task {
  int? id;
  String title;
  String description;
  DateTime deadline;
  bool isDone;

  Task({
    this.id,
    required this.title,
    required this.description,
    required this.deadline,
    this.isDone = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'deadline': deadline.toIso8601String(),
      'isDone': isDone ? 1 : 0,
    };
  }

  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      deadline: DateTime.parse(map['deadline']),
      isDone: map['isDone'] == 1,
    );
  }
}