import 'package:flutter/material.dart';

class RecetaDog extends StatelessWidget {
  const RecetaDog({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final ingredientes = [
      "Pan para perro",
      "Salchicha",
      "Papas trituradas",
      "Salsa de tomate",
      "Mayonesa",
      "Mostaza",
      "Queso rallado",
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Receta Perro Caliente")),
      backgroundColor: Colors.black87,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Cómo hacer un perro caliente",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: width * 0.06,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              Center(
                child: Image.network(
                  "https://img.freepik.com/vector-gratis/contorno-color-perrito-caliente_78370-497.jpg",
                  width: width * 0.6,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                "Ingredientes:",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: width * 0.05,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: ingredientes.map((item) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Text(
                      "• $item",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: width * 0.045,
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),
              Text(
                "Preparación:",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: width * 0.05,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                "1. Cocina la salchicha.\n"
                "2. Calienta el pan.\n"
                "3. Coloca la salchicha dentro del pan.\n"
                "4. Agrega papas trituradas.\n"
                "5. Añade salsas al gusto.\n"
                "6. Sirve y disfruta.",
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: width * 0.045,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
