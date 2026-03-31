import 'package:flutter/material.dart';

class RecetaBBQ extends StatelessWidget {
  const RecetaBBQ({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final ingredientes = [
      "Alas de pollo",
      "Salsa BBQ",
      "Sal",
      "Pimienta",
      "Aceite",
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Receta Alas BBQ")),
      backgroundColor: Colors.black87,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Cómo hacer alas BBQ",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: width * 0.06,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              Center(
                child: Image.network(
                  "https://img.freepik.com/vector-premium/deliciosas-alas-pollo-dibujos-animados-salsa-icono-vectorial-vector-plano_1022901-130681.jpg",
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
                "1. Lava y seca las alas.\n"
                "2. Agrega sal y pimienta.\n"
                "3. Fríe o hornea las alas.\n"
                "4. Añade la salsa BBQ.\n"
                "5. Cocina unos minutos más.\n"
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
