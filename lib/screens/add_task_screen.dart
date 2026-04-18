import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import '../models/task.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key, required this.onAddTask});
  final void Function(Task task) onAddTask;

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final _titleController = TextEditingController();
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;
  File? _pickedImage;

  void _presentDatePicker() async {
    final now = DateTime.now();
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: now,
      lastDate: DateTime(now.year + 5),
    );
    setState(() => _selectedDate = pickedDate);
  }

  void _presentTimePicker() async {
    final pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    setState(() => _selectedTime = pickedTime);
  }

  void _takePicture() async {
    final imagePicker = ImagePicker();
    final pickedImage = await imagePicker.pickImage(
      source: ImageSource.camera,
      maxWidth: 600,
    );
    if (pickedImage == null) return;
    setState(() => _pickedImage = File(pickedImage.path));
  }

  void _submitTaskData() {
    if (_titleController.text.trim().isEmpty || _selectedDate == null || _selectedTime == null || _pickedImage == null) {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Entrada inválida'),
          content: const Text('Por favor, asegúrate de ingresar un título, fecha, hora y tomar una foto.'),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Ok'))
          ],
        ),
      );
      return;
    }

    final finalDateTime = DateTime(
      _selectedDate!.year, _selectedDate!.month, _selectedDate!.day,
      _selectedTime!.hour, _selectedTime!.minute,
    );

    widget.onAddTask(Task(
      title: _titleController.text,
      dateTime: finalDateTime,
      imagePath: _pickedImage!.path,
    ));
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: _titleController,
            decoration: const InputDecoration(labelText: 'Título de la tarea'),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Text(_selectedDate == null 
                  ? 'Sin fecha' 
                  : DateFormat.yMd().format(_selectedDate!)),
              ),
              IconButton(onPressed: _presentDatePicker, icon: const Icon(Icons.calendar_month)),
              Expanded(
                child: Text(_selectedTime == null 
                  ? 'Sin hora' 
                  : _selectedTime!.format(context)),
              ),
              IconButton(onPressed: _presentTimePicker, icon: const Icon(Icons.schedule)),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            height: 150,
            decoration: BoxDecoration(border: Border.all(color: Colors.grey)),
            child: _pickedImage != null 
              ? Image.file(_pickedImage!, fit: BoxFit.cover) 
              : const Center(child: Text('Ninguna foto tomada')),
          ),
          TextButton.icon(
            onPressed: _takePicture, 
            icon: const Icon(Icons.camera), 
            label: const Text('Tomar Foto Obligatoria')
          ),
          const Spacer(),
          ElevatedButton(
            onPressed: _submitTaskData,
            child: const Text('Guardar Tarea'),
          )
        ],
      ),
    );
  }
}