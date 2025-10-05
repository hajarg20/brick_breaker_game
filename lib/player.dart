import 'package:flutter/material.dart';

class Player extends StatelessWidget {
  const Player({super.key, this.playerX, this.playerWidth});
  final double? playerX;
  final double? playerWidth;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment(
        (2 * playerX! + playerWidth!) / (2 - playerWidth!),
        0.9,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Container(
          height: 24,
          width: MediaQuery.of(context).size.width * playerWidth! / 3,
          color: Colors.deepPurple,
        ),
      ),
    );
  }
}
