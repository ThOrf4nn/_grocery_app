import 'package:flutter/material.dart';

class Detaling extends StatefulWidget {
  const Detaling({super.key});

  @override
  State<Detaling> createState() => _DetalingState();
}

class _DetalingState extends State<Detaling> {
  final List<String> images = [
    'assets/images/apple.png',
    'assets/images/banana.png',
    'assets/images/orange.png',
    'assets/images/watermelon.png',
    'assets/images/strawberry.png',
    'assets/images/dragon.png',
  ];
  int index = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(children: [Align(child: Image.asset(images[index]))]),
    );
  }
}
