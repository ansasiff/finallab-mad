import 'package:flutter/material.dart';
import 'quiz_page.dart';

class ResultPage extends StatelessWidget {
  final int score;
  final int total;

  const ResultPage({super.key, required this.score, required this.total});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('You scored', style: TextStyle(fontSize: 24, color: Colors.grey[700])),
              const SizedBox(height: 20),
              Text('$score / $total', style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Colors.indigo)),
              const SizedBox(height: 40),
              ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const QuizPage()));
                  },
                  child: const Text('Restart Quiz'))
            ],
          ),
        ),
      ),
    );
  }
}
