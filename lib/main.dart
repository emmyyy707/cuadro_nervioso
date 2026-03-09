import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CuadradoNervioso(),
    );
  }
}

class CuadradoNervioso extends StatefulWidget {
  const CuadradoNervioso({super.key});

  @override
  State<CuadradoNervioso> createState() => _CuadradoNerviosoState();
}

class _CuadradoNerviosoState extends State<CuadradoNervioso> {

  double size = 100;
  Color color = Colors.blue;

  Offset position = const Offset(150, 300);

  final Random random = Random();

  Color generarColor() {
    return Color.fromARGB(
      255,
      random.nextInt(256),
      random.nextInt(256),
      random.nextInt(256),
    );
  }

  double generarTamano() {
    return 50 + random.nextInt(150).toDouble();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Cuadrado Nervioso")),
      body: Stack(
        children: [

          Positioned(
            left: position.dx,
            top: position.dy,

            child: GestureDetector(

              // TOQUE SIMPLE
              onTap: () {
                setState(() {
                  color = generarColor();
                  size = generarTamano();
                });
              },

              // DOBLE TOQUE
              onDoubleTap: () {
                setState(() {
                  size = 100;
                });
              },

              // ARRASTRAR
              onPanUpdate: (details) {
                setState(() {
                  position += details.delta;
                });
              },

              child: Container(
                width: size,
                height: size,
                color: color,
              ),
            ),
          )

        ],
      ),
    );
  }
}