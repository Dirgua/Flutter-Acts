import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: ListView(
          children: [imageSection, titleSection, buttonSection, textSection],
        ),
      ),
    );
  }
}

// --- PIEZAS DEL DISEÑO (VARIABLES AL FINAL) ---
// 1. IMAGEN DEL CEREBRO
final imageSection = Image.asset(
  'assets/cerebro.png',
  width: double.infinity,
  fit: BoxFit.contain,
);
// 2. TÍTULO: El Misterio de la Sinapsis
final titleSection = Container(
  padding: const EdgeInsets.all(32),
  child: Row(
    children: [
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'La Red Neuronal Humana',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            Text(
              'Explorando el Sistema Nervioso Central',
              style: TextStyle(color: Colors.deepPurple),
            ),
          ],
        ),
      ),
      Icon(
        Icons.psychology,
        color: Colors.deepPurple,
      ), // Icono de cerebro/mente
      Text(' 9.5'), // Calificación "científica"
    ],
  ),
);
// 3. BOTONES: Acciones de Investigación
final buttonSection = Row(
  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  children: [
    // Botón INFO
    Column(
      children: [
        Icon(Icons.info_outline, color: Colors.indigo),
        Text('DATOS', style: TextStyle(color: Colors.indigo)),
      ],
    ),
    // Botón MAPA
    Column(
      children: [
        Icon(Icons.map_outlined, color: Colors.indigo),
        Text('MAPA', style: TextStyle(color: Colors.indigo)),
      ],
    ),
    // Botón COMPARTIR
    Column(
      children: [
        Icon(Icons.science_outlined, color: Colors.indigo),
        Text('LAB', style: TextStyle(color: Colors.indigo)),
      ],
    ),
  ],
);
// 4. TEXTO DE INTRODUCCIÓN
final textSection = Padding(
  padding: EdgeInsets.all(32),
  child: Text(
    'La neurociencia es el estudio del sistema nervioso. Su objetivo es comprender cómo '
    'funciona el cerebro para producir conductas y funciones cognitivas complejas. '
    'Desde las sinapsis químicas hasta las redes neuronales a gran escala, '
    'cada conexión define quiénes somos...',
    softWrap: true,
  ),
);
