import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utils/storage_helper.dart';
import '../models/quiz_result.dart';
import '../viewmodels/theme_viewmodel.dart';
import '../viewmodels/quiz_viewmodel.dart';
import 'quiz_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeVM = context.read<ThemeViewModel>();
    final quizVM = context.read<QuizViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz Home'),
        actions: [
          IconButton(
            icon: const Icon(Icons.dark_mode),
            onPressed: themeVM.toggleTheme,
          ),
        ],
      ),
      body: Column(
        children: [
          ElevatedButton(
            onPressed: () {
              quizVM.reset();
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const QuizScreen()),
              );
            },
            child: const Text('Start Quiz'),
          ),
          const SizedBox(height: 12),
          const Text('History', style: TextStyle(fontSize: 20)),
          Expanded(
            child: FutureBuilder<List<QuizResult>>(
              future: StorageHelper.getHistory(),
              builder: (_, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.data!.isEmpty) {
                  return const Center(child: Text('No history yet'));
                }
                return ListView(
                  children: snapshot.data!
                      .map(
                        (e) => ListTile(
                      title: Text('Score: ${e.score}/${e.total}'),
                      subtitle: Text(e.date.toString()),
                    ),
                  )
                      .toList(),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
