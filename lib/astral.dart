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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Lado Izquierdo (Texto) - Centrado verticalmente
          Expanded(
            flex: 2,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
              child: Column(
                mainAxisAlignment:
                    MainAxisAlignment.center, // Centra las letras verticalmente
                children: [
                  const Text(
                    'Nebulosa Orión',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.all(20),
                    child: Text(
                      'La nebulosa de Orión es una de las nebulosas más brillantes que existen, y es visible a simple vista en el cielo nocturno. Se encuentra a una distancia de aproximadamente 1,344 años luz de la Tierra.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontFamily: 'Georgia', fontSize: 14),
                    ),
                  ),

                  // Caja Roja para Ratings e Iconos (Estructura de la imagen)
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.red, width: 2),
                    ),
                    child: Column(
                      children: [
                        // Ratings
                        const Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.star, color: Colors.black, size: 18),
                                Icon(Icons.star, color: Colors.black, size: 18),
                              ],
                            ),
                            Text(
                              '4500 Reviews',
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.w800,
                                fontFamily: 'Roboto',
                                letterSpacing: 0.5,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        // Especificaciones con iconos verdes
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _buildInfoColumn(
                              Icons.auto_awesome,
                              'DISTANCIA:',
                              '1344 ly',
                            ),
                            _buildInfoColumn(Icons.wb_sunny, 'CALOR:', 'Alta'),
                            _buildInfoColumn(Icons.public, 'TIPO:', 'Gas'),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Lado Derecho (Imagen)
          Expanded(
            flex: 3,
            child: Image.asset('assets/astral.png', fit: BoxFit.cover),
          ),
        ],
      ),
    );
  }

  Column _buildInfoColumn(IconData icon, String label, String value) {
    return Column(
      children: [
        Icon(icon, color: Colors.green[500]),
        const SizedBox(height: 5),
        Text(
          label,
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w800,
            fontFamily: 'Roboto',
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          value,
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w800,
            fontFamily: 'Roboto',
            letterSpacing: 0.5,
          ),
        ),
      ],
    );
  }
}
