import 'dart:io';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/task.dart';
import '../services/notification_service.dart';
import 'add_task_screen.dart';

class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  final List<Task> _registeredTasks = [];

  void _openAddTaskOverlay() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => SizedBox(
        height: MediaQuery.of(ctx).size.height * 0.8,
        child: AddTaskScreen(onAddTask: _addTask),
      ),
    );
  }

  void _addTask(Task task) {
    setState(() {
      _registeredTasks.add(task);
    });
    // Programar la notificación
    NotificationService.scheduleNotification(
      id: task.id.hashCode,
      title: '¡Es hora de tu tarea!',
      body: task.title,
      scheduledTime: task.dateTime,
    );
  }

  void _toggleTaskCompletion(String id) {
    setState(() {
      final taskIndex = _registeredTasks.indexWhere((t) => t.id == id);
      _registeredTasks[taskIndex].isCompleted = !_registeredTasks[taskIndex].isCompleted;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis Tareas'),
        actions: [
          IconButton(onPressed: _openAddTaskOverlay, icon: const Icon(Icons.add)),
        ],
      ),
      body: ListView.builder(
        itemCount: _registeredTasks.length,
        itemBuilder: (ctx, index) {
          final task = _registeredTasks[index];
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              leading: Checkbox(
                value: task.isCompleted,
                onChanged: (bool? value) => _toggleTaskCompletion(task.id),
              ),
              title: Text(
                task.title,
                style: TextStyle(
                  decoration: task.isCompleted ? TextDecoration.lineThrough : null,
                ),
              ),
              subtitle: Text(DateFormat('dd/MM/yyyy HH:mm').format(task.dateTime)),
              trailing: CircleAvatar(
                backgroundImage: FileImage(File(task.imagePath)),
              ),
            ),
          );
        },
      ),
    );
  }
}