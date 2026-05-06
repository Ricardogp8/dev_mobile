class Task {
  int? id;
  String title;
  String description;
  String dueDate;
  bool isImportant;
  bool isDone;
  String category;

  Task({
    this.id,
    required this.title,
    required this.description,
    required this.dueDate,
    required this.isImportant,
    required this.isDone,
    required this.category,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'dueDate': dueDate,
      'isImportant': isImportant ? 1 : 0,
      'isDone': isDone ? 1 : 0,
      'category': category,
    };
  }

  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      dueDate: map['dueDate'],
      isImportant: map['isImportant'] == 1,
      isDone: map['isDone'] == 1,
      category: map['category'],
    );
  }
}