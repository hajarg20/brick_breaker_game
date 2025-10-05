// home_page.dart
import 'dart:async';
import 'package:brickbreakergame/ball.dart';
import 'package:brickbreakergame/brick.dart';
import 'package:brickbreakergame/cover_screen.dart';
import 'package:brickbreakergame/game_over_screen.dart';
import 'package:brickbreakergame/player.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

enum direction { UP, DOWN, LEFT, RIGHT }

class _HomePageState extends State<HomePage> {
  // ball
  double ballX = 0;
  double ballY = 0.8;
  double ballYdirecINCRE = 0.01;
  double ballXdirecINCRE = 0.01;

  var ballXdirec = direction.RIGHT;
  var ballYdirec = direction.UP;

  // bricks layout
  static int numOfBricksInRow = 4;
  static int numOfRows = 3;
  double brickWidth = 0.25;
  double brickHeight = 0.07;

  static double brickGap = 0.1;

  List<List<dynamic>> myBricks = [];

  // game state
  bool hasGameStarted = false;
  bool isGameOver = false;

  // player
  double playerX = 0;
  double playerWidth = 0.35;

  final FocusNode _focusNode = FocusNode();
  Timer? _gameTimer;

  // font style for title
  static var titleFont = GoogleFonts.pressStart2p(
    textStyle: TextStyle(
      color: Colors.deepPurple[600],
      letterSpacing: 2,
      fontSize: 18,
    ),
  );

  @override
  void initState() {
    super.initState();
    generateBricks();
  }

  void generateBricks() {
    myBricks.clear();

    final totalBricksWidth =
        numOfBricksInRow * brickWidth + (numOfBricksInRow - 1) * brickGap;
    final firstCenterX = -(totalBricksWidth / 2) + (brickWidth / 2);

    for (int row = 0; row < numOfRows; row++) {
      for (int i = 0; i < numOfBricksInRow; i++) {
        final centerX = firstCenterX + i * (brickWidth + brickGap);
        final centerY =
            -0.7 + row * (brickHeight + brickGap); // 👈 نزلنا البريكس لتحت
        myBricks.add([centerX, centerY, false]);
      }
    }
  }

  void resetGame() {
    _gameTimer?.cancel();
    _gameTimer = null;

    setState(() {
      ballX = 0;
      ballY = 0.8;
      ballXdirec = direction.RIGHT;
      ballYdirec = direction.UP;
      playerX = 0;
      isGameOver = false;
      hasGameStarted = false;
      generateBricks();
    });
  }

  void startGame() {
    if (_gameTimer != null) return;

    hasGameStarted = true;
    isGameOver = false;

    _gameTimer = Timer.periodic(const Duration(milliseconds: 10), (timer) {
      setState(() {
        MoveBall();
        updateDirection();
        checkForBrokenBricks();

        if (isPlayerDead()) {
          timer.cancel();
          _gameTimer = null;
          isGameOver = true;
        }
      });
    });
  }

  bool isPlayerDead() => ballY >= 1;

  void MoveBall() {
    if (ballXdirec == direction.LEFT) {
      ballX -= ballXdirecINCRE;
    } else {
      ballX += ballXdirecINCRE;
    }

    if (ballYdirec == direction.UP) {
      ballY -= ballYdirecINCRE;
    } else {
      ballY += ballYdirecINCRE;
    }

    if (ballX > 1.5) ballX = 1.5;
    if (ballX < -1.5) ballX = -1.5;
    if (ballY > 1.5) ballY = 1.5;
    if (ballY < -1.5) ballY = -1.5;
  }

  void updateDirection() {
    if (ballY >= 0.9 &&
        ballX >= playerX - (playerWidth / 2) &&
        ballX <= playerX + (playerWidth / 2)) {
      ballYdirec = direction.UP;

      final desiredPlayerCenter = ballX;
      final minPlayerX = -1.0 + (playerWidth / 2);
      final maxPlayerX = 1.0 - (playerWidth / 2);
      double clampedCenter = desiredPlayerCenter.clamp(minPlayerX, maxPlayerX);

      playerX = clampedCenter;

      final relativeHit = (ballX - playerX) / (playerWidth / 2);
      if (relativeHit.abs() > 0.25) {
        ballXdirec = relativeHit < 0 ? direction.LEFT : direction.RIGHT;
      }
    } else if (ballY <= -1) {
      ballYdirec = direction.DOWN;
    }

    if (ballX >= 1) {
      ballXdirec = direction.LEFT;
    } else if (ballX <= -1) {
      ballXdirec = direction.RIGHT;
    }
  }

  void moveLeft() {
    final half = playerWidth / 2;
    final minCenter = -1.0 + half;
    setState(() {
      playerX = (playerX - 0.12).clamp(minCenter, 1.0 - half);
    });
  }

  void moveRight() {
    final half = playerWidth / 2;
    final maxCenter = 1.0 - half;
    setState(() {
      playerX = (playerX + 0.12).clamp(-1.0 + half, maxCenter);
    });
  }

  void checkForBrokenBricks() {
    for (int i = 0; i < myBricks.length; i++) {
      final bx = myBricks[i][0] as double;
      final by = myBricks[i][1] as double;
      final broken = myBricks[i][2] as bool;

      if (!broken &&
          ballX >= bx - (brickWidth / 2) &&
          ballX <= bx + (brickWidth / 2) &&
          ballY <= by + (brickHeight / 2) &&
          ballY >= by - (brickHeight / 2)) {
        myBricks[i][2] = true;

        final leftDist = (ballX - (bx - brickWidth / 2)).abs();
        final rightDist = (ballX - (bx + brickWidth / 2)).abs();
        final topDist = (ballY - (by - brickHeight / 2)).abs();
        final bottomDist = (ballY - (by + brickHeight / 2)).abs();

        final minDist = [
          leftDist,
          rightDist,
          topDist,
          bottomDist,
        ].reduce((a, b) => a < b ? a : b);

        if (minDist == leftDist) {
          ballXdirec = direction.LEFT;
        } else if (minDist == rightDist) {
          ballXdirec = direction.RIGHT;
        } else if (minDist == topDist) {
          ballYdirec = direction.UP;
        } else {
          ballYdirec = direction.DOWN;
        }

        ballXdirecINCRE *= 1.01;
        ballYdirecINCRE *= 1.01;
      }
    }
    setState(() {});
  }

  @override
  void dispose() {
    _gameTimer?.cancel();
    _focusNode.dispose();
    super.dispose();
  }

  Widget _glowingBall() {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          width: 22,
          height: 22,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.deepPurple.withOpacity(0.35),
                blurRadius: 8,
                spreadRadius: 1,
              ),
            ],
          ),
        ),
        myBall(ballX: ballX, ballY: ballY),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return RawKeyboardListener(
      focusNode: _focusNode,
      autofocus: true,
      onKey: (event) {
        if (event.isKeyPressed(LogicalKeyboardKey.arrowLeft)) {
          moveLeft();
        } else if (event.isKeyPressed(LogicalKeyboardKey.arrowRight)) {
          moveRight();
        }
      },
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: hasGameStarted ? null : startGame,
        onHorizontalDragUpdate: (details) {
          final screenWidth = MediaQuery.of(context).size.width;
          final deltaUnits = details.delta.dx / (screenWidth / 2);
          final half = playerWidth / 2;
          setState(() {
            playerX = (playerX + deltaUnits).clamp(-1.0 + half, 1.0 - half);
          });
        },
        child: Scaffold(
          backgroundColor: Colors.deepPurple[100],
          body: Center(
            child: Stack(
              children: [
                GameOverScreen(isGameOver: isGameOver, function: resetGame),
                CoverScreen(HasGameStarted: hasGameStarted),

                _glowingBall(),

                Player(
                  playerX: playerX - (playerWidth / 2),
                  playerWidth: playerWidth,
                ),

                for (var brick in myBricks)
                  Bricks(
                    BrickX: brick[0],
                    BrickY: brick[1],
                    BrickHeight: brickHeight,
                    Brickwidth: brickWidth,
                    brickIsBroken: brick[2],
                  ),

                // 👇 اسم اللعبة في النص بالظبط
                Align(
                  alignment: Alignment.center,
                  child: Text(
                    "BRICKS BREAKER",
                    style: titleFont,
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
