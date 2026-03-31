import 'package:flutter/material.dart';

class RecetaFrench extends StatelessWidget {
  const RecetaFrench({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final ingredientes = [
      "Papas",
      "Salchichas",
      "Aceite",
      "Sal",
      "Salsa de tomate",
      "Mayonesa",
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Receta Salchipapas")),
      backgroundColor: Colors.black87,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Cómo hacer salchipapas",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: width * 0.06,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              Center(
                child: Image.network(
                  "https://img.freepik.com/vector-gratis/dibujado-mano-ilustracion-salchipapa_23-2148792765.jpg",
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
                "1. Pela y corta las papas.\n"
                "2. Fríe las papas en aceite caliente.\n"
                "3. Cocina las salchichas y córtalas.\n"
                "4. Mezcla papas y salchichas.\n"
                "5. Agrega sal y salsas al gusto.\n"
                "6. Sirve caliente.",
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
