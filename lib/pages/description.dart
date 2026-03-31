import 'package:flutter/material.dart';

class Description extends StatelessWidget {
  const Description({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Descripción"),
      ),
      backgroundColor: Color(0xbd292828),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          // 👈 evita errores en pantallas pequeñas
          child: Column(
            children: [
              Text(
                "¿Qué es la comida rápida?",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: MediaQuery.of(context).size.width * 0.06,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 20),
              Container(
                margin: const EdgeInsets.only(bottom: 20),
                child: SizedBox(
                    width: 300,
                    child: Image.network(
                        "https://www.shutterstock.com/image-vector/fiery-burger-fries-fast-food-600nw-2733224613.jpg")),
              ),
              Text(
                "La comida rápida es un tipo de alimentación que se prepara y sirve rápidamente. Generalmente incluye alimentos como hamburguesas, pizzas, perros calientes y papas fritas. Este tipo de comida es popular por su rapidez y facilidad de acceso, aunque su consumo excesivo puede afectar la salud.",
                textAlign: TextAlign.justify,
                style: TextStyle(
                  fontSize: MediaQuery.of(context).size.width * 0.045,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
