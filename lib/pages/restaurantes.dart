import 'package:flutter/material.dart';

class Restaurantes extends StatelessWidget {
  const Restaurantes({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final restaurantes = [
      {"nombre": "Burger House", "direccion": "Calle 10 #20-30, Medellín"},
      {"nombre": "Hot Dog Express", "direccion": "Carrera 45 #50-20, Medellín"},
      {
        "nombre": "Salchipapas El Paisa",
        "direccion": "Av. 80 #65-10, Medellín"
      },
      {"nombre": "Alitas BBQ Grill", "direccion": "Calle 33 #70-15, Medellín"},
      {"nombre": "Fast Food 24/7", "direccion": "Calle 50 #40-25, Medellín"},
      {"nombre": "Burger City", "direccion": "Carrera 70 #30-10, Medellín"},
      {
        "nombre": "La Esquina del Perro",
        "direccion": "Calle 12 #43-55, Medellín"
      },
      {
        "nombre": "Sabor Urbano",
        "direccion": "Av. El Poblado #15-60, Medellín"
      },
      {
        "nombre": "Street Food Medellín",
        "direccion": "Calle 8 #35-20, Medellín"
      },
      {
        "nombre": "La Parrilla Express",
        "direccion": "Carrera 80 #45-90, Medellín"
      },
      {"nombre": "Rápido y Sabroso", "direccion": "Calle 25 #65-30, Medellín"},
      {"nombre": "El Rincón del Sabor", "direccion": "Av. 33 #55-40, Medellín"},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Restaurantes"),
      ),
      backgroundColor: Colors.black87,
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: restaurantes.length,
        itemBuilder: (context, index) {
          final item = restaurantes[index];

          return Card(
            color: Colors.grey[900],
            margin: const EdgeInsets.only(bottom: 15),
            child: ListTile(
              leading: const Icon(Icons.restaurant, color: Colors.white),
              title: Text(
                item["nombre"]!,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: width * 0.045,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                item["direccion"]!,
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: width * 0.04,
                ),
              ),
              trailing: const Icon(Icons.arrow_forward, color: Colors.white),
              onTap: () {
                // acción al hacer clic
                print(item["nombre"]);
              },
            ),
          );
        },
      ),
    );
  }
}
