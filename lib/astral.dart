import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(home: AstralPage()));
}

class AstralPage extends StatelessWidget {
  const AstralPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mundo Astral')),
      body: Row(
        children: [
          // Lado Izquierdo (Texto)
          Expanded(
            child: Column(
              children: [
                const Text(
                  'Nebulosa Orión',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const Text('Una nube de gas y estrellas en el espacio.'),

                // Estrellas
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.star),
                    Icon(Icons.star),
                    Icon(Icons.star),
                    Icon(Icons.star),
                    Icon(Icons.star),
                    Text(' 4500 Reviews'),
                  ],
                ),

                // Iconos
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Column(
                      children: [
                        Icon(Icons.auto_awesome),
                        const Text('Distancia'),
                        const Text('1344 ly'),
                      ],
                    ),
                    Column(
                      children: [
                        Icon(Icons.wb_sunny),
                        const Text('Calor'),
                        const Text('Alta'),
                      ],
                    ),
                    Column(
                      children: [
                        Icon(Icons.public),
                        const Text('Tipo'),
                        const Text('Gas'),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Lado Derecho (Imagen)
          Expanded(child: Image.asset('assets/astral.png')),
        ],
      ),
    );
  }
}
