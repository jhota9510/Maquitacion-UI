import 'package:flutter/material.dart';
import 'package:maquetacionui/pages/recetaBBQ.dart';
import 'package:maquetacionui/pages/recetaBurger.dart';
import 'package:maquetacionui/pages/recetaDog.dart';
import 'package:maquetacionui/pages/recetaFrench.dart';

class Dish extends StatelessWidget {
  const Dish({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text("Platos")),
        backgroundColor: Color(0xbd292828),
        body: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    itemDish(
                      "https://img.freepik.com/vector-gratis/icon-vector-dibujos-animados-hamburguesas-ilustracion-icon-objeto-alimentos-vector-plano-aislado_138676-13218.jpg",
                      "Hamburguesa",
                    ),
                    const SizedBox(width: 90),
                    ElevatedButton(
                      onPressed: () => GOrecetaBurger(context),
                      child: const Text(
                        "Receta",
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    itemDish(
                        "https://img.freepik.com/vector-gratis/contorno-color-perrito-caliente_78370-497.jpg?semt=ais_hybrid&w=740&q=80",
                        "Perro Caliente"),
                    const SizedBox(width: 90),
                    ElevatedButton(
                      onPressed: () => GOrecetaDog(context),
                      child: const Text("Receta"),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    itemDish(
                        "https://img.freepik.com/vector-gratis/dibujado-mano-ilustracion-salchipapa_23-2148792765.jpg?semt=ais_hybrid&w=740&q=80",
                        "Salchipapas"),
                    const SizedBox(width: 90),
                    ElevatedButton(
                      onPressed: () => GOrecetaFrench(context),
                      child: const Text("Receta"),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    itemDish(
                        "https://img.freepik.com/vector-premium/deliciosas-alas-pollo-dibujos-animados-salsa-icono-vectorial-vector-plano_1022901-130681.jpg?semt=ais_incoming&w=740&q=80",
                        "Alas BBQ"),
                    const SizedBox(width: 90),
                    ElevatedButton(
                      onPressed: () => GOrecetaBBQ(context),
                      child: const Text("Receta"),
                    ),
                  ],
                )
              ],
            )),
      );
}

Widget itemDish(String imagen, String nombre) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Row(
        children: [
          Column(
            children: [
              Image.network(imagen, width: 100),
              const SizedBox(width: 10),
              Text(nombre, style: TextStyle(color: Color(0xffffffff))),
            ],
          ),
        ],
      ),
    ],
  );
}

GOrecetaBurger(BuildContext context) {
  Navigator.push(
      context, MaterialPageRoute(builder: (context) => const RecetaBurger()));
}

GOrecetaDog(BuildContext context) {
  Navigator.push(
      context, MaterialPageRoute(builder: (context) => const RecetaDog()));
}

GOrecetaFrench(BuildContext context) {
  Navigator.push(
      context, MaterialPageRoute(builder: (context) => const RecetaFrench()));
}

GOrecetaBBQ(BuildContext context) {
  Navigator.push(
      context, MaterialPageRoute(builder: (context) => const RecetaBBQ()));
}
