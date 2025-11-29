// File: lib/app/data/models/task_model.dart

class TaskModel {
  final String id;
  final String title;
  final String description;
  final DateTime createdAt;
  bool isCompleted;

  TaskModel({
    required this.id,
    required this.title,
    this.description = '', // Default value for description is empty string
    DateTime? createdAt,
    this.isCompleted = false,
  }) : createdAt = createdAt ?? DateTime.now(); // Sets createdAt to now if null

  // Method untuk mengubah objek menjadi Map (misal: untuk disimpan ke database)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'createdAt': createdAt.toIso8601String(), // Convert DateTime to String
      'isCompleted': isCompleted,
    };
  }

  // Factory Constructor untuk membuat objek dari Map (misal: dari database)
  factory TaskModel.fromMap(Map<String, dynamic> map) {
    return TaskModel(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      createdAt: DateTime.parse(map['createdAt']), // Convert String back to DateTime
      isCompleted: map['isCompleted'] ?? false,
    );
  }

  // Method untuk membuat salinan objek dengan properti yang diubah
  TaskModel copyWith({
    String? id,
    String? title,
    String? description,
    DateTime? createdAt,
    bool? isCompleted,
  }) {
    return TaskModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}