import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/quiz_viewmodel.dart';
import '../widgets/answer_button.dart';
import 'result_screen.dart';

class QuizScreen extends StatelessWidget {
  const QuizScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final quizVM = context.watch<QuizViewModel>();

    if (quizVM.isFinished) {
      quizVM.saveResult();
      return const ResultScreen();
    }

    final question = quizVM.currentQuestion;


    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            LinearProgressIndicator(
              value:
              (quizVM.currentIndex + 1) / quizVM.totalQuestions,
            ),
            const SizedBox(height: 20),
            Text(
              question.text,
              style: const TextStyle(fontSize: 22),
            ),
            const SizedBox(height: 20),
            ...List.generate(
              question.options.length,
                  (index) => AnswerButton(
                text: question.options[index],
                onTap: () => quizVM.answerQuestion(index),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
