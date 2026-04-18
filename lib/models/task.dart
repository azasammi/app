import 'package:uuid/uuid.dart';

const uuid = Uuid();

class Task {
  Task({
    required this.title,
    required this.dateTime,
    required this.imagePath,
    this.isCompleted = false,
  }) : id = uuid.v4();

  final String id;
  final String title;
  final DateTime dateTime;
  final String imagePath; // Ruta de la foto tomada
  bool isCompleted;
}