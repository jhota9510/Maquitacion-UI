import 'package:flutter/material.dart';

class RecetaBurger extends StatelessWidget {
  const RecetaBurger({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final ingredientes = [
      "Pan para hamburguesa",
      "Carne molida",
      "Queso",
      "Lechuga",
      "Tomate",
      "Salsa (ketchup, mayonesa)",
      "Sal y pimienta",
    ];
    return Scaffold(
      appBar: AppBar(
        title: const Text("Receta Hamburguesa"),
      ),
      backgroundColor: Colors.black87,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // TÍTULO
              Text(
                "Cómo hacer una hamburguesa",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: width * 0.06,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              // IMAGEN RESPONSIVE
              Center(
                child: Image.network(
                  "https://img.freepik.com/vector-gratis/icon-vector-dibujos-animados-hamburguesas-ilustracion-icon-objeto-alimentos-vector-plano-aislado_138676-13218.jpg",
                  width: width * 0.6, // 👈 adaptable
                ),
              ),

              const SizedBox(height: 20),

              // INGREDIENTES
              Text(
                "Ingredientes:",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: width * 0.05,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              // LISTA DE INGREDIENTES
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

              // PREPARACIÓN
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
                "1. Forma la carne en forma de hamburguesa.\n"
                "2. Agrega sal y pimienta al gusto.\n"
                "3. Cocina la carne en una sartén o parrilla.\n"
                "4. Coloca el queso sobre la carne caliente.\n"
                "5. Abre el pan y agrega los ingredientes.\n"
                "6. Arma la hamburguesa con carne, vegetales y salsas.\n"
                "7. Sirve y disfruta.",
                textAlign: TextAlign.justify,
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
