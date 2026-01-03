import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  final int score;
  const ResultScreen({super.key, required this.score});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        color: Colors.teal[50],
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Quiz Completed!',
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color.fromRGBO(37, 104, 72, 1)),
            ),
            const SizedBox(height: 30),
            Text(
              'Your Score: $score / ${15}', 
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.teal[700]),
            ),
            const SizedBox(height: 60),
            ElevatedButton(
              onPressed: () {
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color.fromRGBO(37, 104, 72, 1),
                padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 18),
              ),
               child: const Text(
                'Restart Quiz',
                style: TextStyle(
                  fontSize: 20, 
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
