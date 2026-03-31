import 'package:flutter/material.dart';
import 'package:maquetacionui/pages/description.dart';
import 'package:maquetacionui/pages/restaurantes.dart';
import 'dish.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Menu Principal"),
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: NetworkImage(
              "https://img.freepik.com/vector-gratis/pizarra-comida-rapida_1284-5620.jpg",
            ),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          color: Colors.black.withOpacity(0.5), // 👈 transparencia
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ButtonPP(
                  text: "Ver Descripción",
                  icon: Icons.description,
                  onPressed: () => GoDescription(context),
                ),
                const SizedBox(height: 20),
                ButtonPP(
                  text: "Ver Platos",
                  icon: Icons.restaurant_menu,
                  onPressed: () => GoDish(context),
                ),
                const SizedBox(height: 20),
                ButtonPP(
                  text: "Ver Restaurantes",
                  icon: Icons.store,
                  onPressed: () => GoRestaurantes(context),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Widget ButtonPP({
  required String text,
  required IconData icon,
  required VoidCallback onPressed,
}) {
  return SizedBox(
    width: double.infinity,
    height: 55,
    child: ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: Color(0xff2b2a2a),
        foregroundColor: Colors.white,
        elevation: 5,
        shadowColor: Colors.black54,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 22),
          const SizedBox(width: 10),
          Text(
            text,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
        ],
      ),
    ),
  );
}

GoDish(BuildContext context) {
  Navigator.push(
      context, MaterialPageRoute(builder: (context) => const Dish()));
}

GoDescription(BuildContext context) {
  Navigator.push(
      context, MaterialPageRoute(builder: (context) => const Description()));
}

GoRestaurantes(BuildContext context) {
  Navigator.push(
      context, MaterialPageRoute(builder: (context) => const Restaurantes()));
}
