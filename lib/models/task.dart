// lib/models/task.dart
class Task {
  final String id;
  final String title;
  final String description;
  final DateTime scheduledTime;
  bool isCompleted;
  String? photoPath;
  DateTime? completedTime;
  String? emotion;

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.scheduledTime,
    this.isCompleted = false,
    this.photoPath,
    this.completedTime,
    this.emotion,
  });
}

// Datos en memoria para fácil acceso entre pantallas
List<Task> globalTasks = [];