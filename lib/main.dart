import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mini Cricket',
      home: const CricketScreen(),
    );
  }
}

class CricketScreen extends StatefulWidget {
  const CricketScreen({super.key});

  @override
  State<CricketScreen> createState() => _CricketScreenState();
}

class _CricketScreenState extends State<CricketScreen> {
  int runs = 0;
  int balls = 6;
  String message = '';

  final Random random = Random();

  void bat() {
    int score = random.nextInt(7); // 0 to 6

    setState(() {
      runs = runs + score;
      balls = balls - 1;

      if (score == 0) {
        message = 'No Runs';
      } else {
        message = '$score Runs';
      }
    });
  }

  void restart() {
    setState(() {
      runs = 0;
      balls = 6;
      message = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[700],
      appBar: AppBar(
        title: const Text('Mini Cricket'),
        centerTitle: true,
        backgroundColor: Colors.blue[900],
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                
                Column(
                  children: [
                    Container(
                      width: 110,
                      height: 110,
                      color: Colors.white,
                      alignment: Alignment.center,
                      child: const Text('🏏', style: TextStyle(fontSize: 60)),
                    ),
                    const SizedBox(height: 8),
                    const Text('Runs',
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold)),
                    Text('$runs',
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 25,
                            fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(width: 15),
                
                Column(
                  children: [
                    Container(
                      width: 110,
                      height: 110,
                      color: Colors.white,
                      alignment: Alignment.center,
                      child: Container(
                        width: 85,
                        height: 85,
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text('Balls',
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold)),
                    Text('$balls',
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 25,
                            fontWeight: FontWeight.bold)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 15),
            Text(message,
                style: const TextStyle(
                    color: Colors.white, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            if (balls > 0)
              ElevatedButton(
                onPressed: bat,
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue[900],
                    foregroundColor: Colors.white),
                child: const Text('Bat'),
              )
            else
              ElevatedButton(
                onPressed: restart,
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red[700],
                    foregroundColor: Colors.white),
                child: const Text('Restart'),
              ),
          ],
        ),
      ),
    );
  }
}
