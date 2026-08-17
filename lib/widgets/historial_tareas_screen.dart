import 'package:flutter/material.dart';

class TareaCompletada {
  final String titulo;
  final String descripcion;
  final String urlFoto;

  TareaCompletada({required this.titulo, required this.descripcion, required this.urlFoto});
}

class PantallaHistorialTareas extends StatelessWidget {
  final List<TareaCompletada> tareas = [
    TareaCompletada(
      titulo: "Limpiar el jardín",
      descripcion: "Se cortó el pasto y se regaron las plantas.",
      urlFoto: "https://via.placeholder.com/150",
    ),
    TareaCompletada(
      titulo: "Diseño de la App",
      descripcion: "Se terminó la interfaz principal.",
      urlFoto: "https://via.placeholder.com/150/0000FF/808080?Text=App",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Historial de Tareas"),
        backgroundColor: Colors.green,
      ),
      body: tareas.isEmpty
          ? Center(child: Text("Aún no tienes tareas completadas."))
          : ListView.builder(
              itemCount: tareas.length,
              itemBuilder: (context, index) {
                final tarea = tareas[index];
                return Card(
                  margin: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  elevation: 3,
                  child: ListTile(
                    contentPadding: EdgeInsets.all(10),
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        tarea.urlFoto,
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                            Icon(Icons.image_not_supported, size: 60),
                      ),
                    ),
                    title: Text(
                      tarea.titulo,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(tarea.descripcion),
                    trailing: Icon(Icons.check_circle, color: Colors.green),
                  ),
                );
              },
            ),
    );
  }
}