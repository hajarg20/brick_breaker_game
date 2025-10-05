import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class GameOverScreen extends StatelessWidget {
  const GameOverScreen({super.key, required this.isGameOver, this.function});

  final bool isGameOver;
  final VoidCallback? function;

  static var gamefont = GoogleFonts.pressStart2p(
    textStyle: TextStyle(
      color: Colors.deepPurple,
      letterSpacing: 0,
      fontSize: 28,
    ),
  );

  @override
  Widget build(BuildContext context) {
    return isGameOver
        ? Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('GAME OVER', style: gamefont),

                const SizedBox(height: 60),

                GestureDetector(
                  onTap: function,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.pinkAccent,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'Play Again',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          )
        : Container();
  }
}
