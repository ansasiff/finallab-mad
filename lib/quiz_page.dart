import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'result_page.dart';
import 'auth_service.dart';
import 'package:provider/provider.dart';

class Question {
  String question;
  List<String> options;
  String answer;

  Question({required this.question, required this.options, required this.answer});
}

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int currentQuestion = 0;
  int score = 0;
  List<Question> questions = [];

  @override
  void initState() {
    super.initState();
    fetchQuestions();
  }

  void fetchQuestions() async {
    var snapshot = await FirebaseFirestore.instance.collection('questions').get();
    setState(() {
      questions = snapshot.docs.map((doc) => Question(
        question: doc['question'],
        options: List<String>.from(doc['options']),
        answer: doc['answer'],
      )).toList();
    });
  }

  void nextQuestion(bool correct) {
    if (correct) score++;
    if (currentQuestion < questions.length - 1) {
      setState(() {
        currentQuestion++;
      });
    } else {
      Navigator.pushReplacement(
          context,
          MaterialPageRoute(
              builder: (context) => ResultPage(score: score, total: questions.length)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthService>(context);

    if (questions.isEmpty) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    var question = questions[currentQuestion];
    double progress = (currentQuestion + 1) / questions.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Advanced Quiz'),
        actions: [
          IconButton(
              onPressed: () async {
                await auth.signOut();
              },
              icon: const Icon(Icons.logout))
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            LinearProgressIndicator(value: progress, minHeight: 8),
            const SizedBox(height: 20),
            Text('Question ${currentQuestion + 1} of ${questions.length}',
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(question.question, style: const TextStyle(fontSize: 20)),
              ),
            ),
            const SizedBox(height: 20),
            ...question.options.map((option) => GestureDetector(
              onTap: () => nextQuestion(option == question.answer),
              child: Card(
                color: Colors.indigo.shade50,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                margin: const EdgeInsets.symmetric(vertical: 8),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(option, style: const TextStyle(fontSize: 18)),
                ),
              ),
            ))
          ],
        ),
      ),
    );
  }
}
