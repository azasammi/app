import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
// Asegúrate de que esta ruta coincida con el nombre de tu proyecto y carpetas
import 'package:appnotis/screens/task_list_screen.dart'; 

void main() {
  testWidgets('Prueba de inicio de la App de Tareas', (WidgetTester tester) async {
    // 1. Construimos la aplicación usando tu nueva pantalla principal
    await tester.pumpWidget(
      const MaterialApp(
        home: TaskListScreen(),
      ),
    );

    // 2. Verificamos que la AppBar con el texto 'Mis Tareas' se haya renderizado
    expect(find.text('Mis Tareas'), findsOneWidget);
  });
}