import 'package:flutter/material.dart';

void main() => runApp(const RotatingSquareApp());

class RotatingSquareApp extends StatelessWidget {
  const RotatingSquareApp({super.key});

  @override
  Widget build(BuildContext context) => const MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Rotating Square',
    home: RotatingSquare(),
  );
}

class RotatingSquare extends StatefulWidget {
  const RotatingSquare({super.key});

  @override
  State<RotatingSquare> createState() => _RotatingSquareState();
}

class _RotatingSquareState extends State<RotatingSquare>
    with SingleTickerProviderStateMixin {
  late final AnimationController controller;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xfffafafa),
    body: Center(
      child: RotationTransition(
        key: const ValueKey('rotating-square'),
        turns: controller,
        child: const SizedBox(
          width: 100,
          height: 100,
          child: ColoredBox(color: Color(0xffffa500)),
        ),
      ),
    ),
  );
}
