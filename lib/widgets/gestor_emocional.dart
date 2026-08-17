import 'package:flutter/material.dart';

class GestorEmocional extends StatefulWidget {
  @override
  _GestorEmocionalState createState() => _GestorEmocionalState();
}

class _GestorEmocionalState extends State<GestorEmocional> {
  double _nivelEmocion = 5;

  String _obtenerEstadoEmocional(double valor) {
    if (valor <= 3) return "😔 Mal";
    if (valor <= 5) return "😐 Regular";
    if (valor <= 7) return "🙂 Bien";
    if (valor <= 9) return "😊 Muy bien";
    return "🤩 ¡Excelente!";
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: EdgeInsets.all(16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "¿Cómo te sientes hoy?",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Text(
              _obtenerEstadoEmocional(_nivelEmocion),
              style: TextStyle(fontSize: 28, color: Colors.blueAccent),
            ),
            SizedBox(height: 10),
            Slider(
              value: _nivelEmocion,
              min: 1,
              max: 10,
              divisions: 9,
              label: _nivelEmocion.round().toString(),
              activeColor: Colors.blueAccent,
              inactiveColor: Colors.blue.withOpacity(0.3),
              onChanged: (nuevoValor) {
                setState(() {
                  _nivelEmocion = nuevoValor;
                });
              },
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("1 (Mal)", style: TextStyle(color: Colors.grey)),
                Text("10 (Muy bien)", style: TextStyle(color: Colors.grey)),
              ],
            ),
            SizedBox(height: 15),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Emoción registrada: ${_nivelEmocion.round()}")),
                );
              },
              child: Text("Guardar mi estado"),
            )
          ],
        ),
      ),
    );
  }
}