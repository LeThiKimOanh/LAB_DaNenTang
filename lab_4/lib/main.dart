import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const Magic8BallApp());
}

class Magic8BallApp extends StatelessWidget {
  const Magic8BallApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const Magic8BallPage(),
    );
  }
}

class Magic8BallPage extends StatefulWidget {
  const Magic8BallPage({super.key});

  @override
  State<Magic8BallPage> createState() => _Magic8BallPageState();
}

class _Magic8BallPageState extends State<Magic8BallPage> {
  final List<String> ballImages = [
    'assets/ball1.jpg',
    'assets/ball2.png',
    'assets/ball3.png',
    'assets/ball4.jpg',
    'assets/ball5.jpg',
  ];

  // Danh sách câu trả lời
  final List<String> answers = [
    'Yes',
    'No',
    'Maybe',
    'Ask again later',
    'Definitely',
  ];

  String currentBall = 'assets/ball1.jpg';
  String currentAnswer = 'Ask a question';

  void shakeBall() {
    setState(() {
      currentBall = ballImages[Random().nextInt(ballImages.length)];

      currentAnswer = answers[Random().nextInt(answers.length)];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurpleAccent,
      appBar: AppBar(
        title: const Text('Magic 8 Ball'),
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextButton(
              onPressed: shakeBall,
              child: Image.asset(currentBall, width: 200),
            ),
            const SizedBox(height: 30),

            Text(
              currentAnswer,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 24,
                color: Colors.white,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
            const SizedBox(height: 30),
            // Nút bấm
            ElevatedButton(
              onPressed: shakeBall,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.deepPurple,
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 15,
                ),
              ),
              child: const Text(
                'Shake Ball',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
