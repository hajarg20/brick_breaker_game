import 'package:flutter/material.dart';

class Bricks extends StatelessWidget {
  const Bricks({
    super.key,
    required this.BrickHeight,
    required this.Brickwidth,
    required this.BrickX,
    required this.BrickY,
    this.brickIsBroken = false, // 👈 default value
  });

  final double BrickHeight;
  final double Brickwidth;
  final double BrickX;
  final double BrickY;
  final bool brickIsBroken;

  @override
  Widget build(BuildContext context) {
    return brickIsBroken
        ? const SizedBox.shrink()
        : Container(
            alignment: Alignment(BrickX, BrickY),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(5),
              child: Container(
                color: Colors.deepPurple,
                height: MediaQuery.of(context).size.height * BrickHeight / 2,
                width: MediaQuery.of(context).size.width * Brickwidth / 2,
              ),
            ),
          );
  }
}
