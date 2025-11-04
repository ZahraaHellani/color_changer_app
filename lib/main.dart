import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const ColorChangerApp());
}

class ColorChangerApp extends StatelessWidget {
  const ColorChangerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ColorChangerScreen(),
    );
  }
}

class ColorChangerScreen extends StatefulWidget {
  const ColorChangerScreen({super.key});

  @override
  State<ColorChangerScreen> createState() => _ColorChangerScreenState();
}

class _ColorChangerScreenState extends State<ColorChangerScreen> {
  Color _color1 = const Color.fromARGB(255, 41, 52, 155);
  Color _color2 = const Color.fromARGB(255, 162, 180, 238);
  int _red = 206, _green = 10, _blue = 50;

  int _directionIndex = 0;
  final List<String> _directions = [
    "Vertical",
    "Horizontal",
    "Left-Right",
    "Right-Left",
  ];

  Alignment _begin = Alignment.topCenter;
  Alignment _end = Alignment.bottomCenter;

  void _changeColor() {
    setState(() {
      final random = Random();
      _red = random.nextInt(256);
      _green = random.nextInt(256);
      _blue = random.nextInt(256);

      _color1 = Color.fromARGB(255, _red, _green, _blue);
      _color2 = Color.fromARGB(
        255,
        (_red + 100).clamp(0, 255),
        (_green + 60).clamp(0, 255),
        (_blue + 80).clamp(0, 255),
      );
    });
  }

  void _changeDirection() {
    setState(() {
      _directionIndex = (_directionIndex + 1) % 4;

      switch (_directionIndex) {
        case 0:
          _begin = Alignment.topCenter;
          _end = Alignment.bottomCenter;
          break;
        case 1:
          _begin = Alignment.centerLeft;
          _end = Alignment.centerRight;
          break;
        case 2:
          _begin = Alignment.topLeft;
          _end = Alignment.bottomRight;
          break;
        case 3:
          _begin = Alignment.topRight;
          _end = Alignment.bottomLeft;
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 600),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: _begin,
            end: _end,
            colors: [_color1, _color2],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white.withOpacity(0.8),
                  foregroundColor: Colors.black87,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25)),
                ),
                onPressed: _changeColor,
                child: const Text(
                  "Change Color",
                  style: TextStyle(fontSize: 18),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Red: $_red  Green: $_green  Blue: $_blue',
                style: const TextStyle(fontSize: 18, color: Colors.white),
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white.withOpacity(0.8),
                  foregroundColor: Colors.black87,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25)),
                ),
                onPressed: _changeDirection,
                child: const Text(
                  "Change Direction",
                  style: TextStyle(fontSize: 18),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Direction: ${_directions[_directionIndex]}',
                style: const TextStyle(fontSize: 18, color: Colors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
}