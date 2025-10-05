import 'package:flutter/material.dart';

class CoverScreen extends StatelessWidget {
  const CoverScreen({super.key, required this.HasGameStarted});
  final bool HasGameStarted;

  @override
  Widget build(BuildContext context) {
    return HasGameStarted
        ? Container()
        : Container(
            alignment: Alignment(0, -0.09),
            child: Text(
              'Tap to Play',
              style: TextStyle(color: Colors.pinkAccent),
            ),
          );
  }
}
