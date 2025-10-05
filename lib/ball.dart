import 'package:flutter/material.dart';

class myBall extends StatelessWidget {
  const myBall({super.key, this.ballX, this.ballY});
  final ballX;
  final ballY;
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment(ballX, ballY),

      child: Container(
        height: 25,
        width: 25,

        decoration: BoxDecoration(
          color: Colors.pinkAccent,
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}
