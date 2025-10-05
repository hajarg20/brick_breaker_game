import 'package:brickbreakergame/home_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const brickBreakerGame());
}

class brickBreakerGame extends StatelessWidget {
  const brickBreakerGame({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomePage());
  }
}
