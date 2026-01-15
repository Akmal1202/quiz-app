import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/quiz_viewmodel.dart';
import 'home_screen.dart';
import 'quiz_screen.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final quizVM = context.read<QuizViewModel>();

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Quiz Finished!',
              style: TextStyle(fontSize: 26),
            ),
            const SizedBox(height: 16),
            Text(
              'Your Score: ${quizVM.score} / ${quizVM.totalQuestions}',
              style: const TextStyle(fontSize: 22),
            ),
            const SizedBox(height: 30),

            ElevatedButton(
              child: const Text('Restart Quiz'),
              onPressed: () {
                quizVM.reset();
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const QuizScreen()),
                      (_) => false,
                );
              },
            ),

            const SizedBox(height: 12),

            ElevatedButton(
              child: const Text('Back to Home'),
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const HomeScreen()),
                      (_) => false,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
