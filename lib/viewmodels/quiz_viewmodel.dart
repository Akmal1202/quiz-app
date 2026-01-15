import 'dart:math';
import 'package:flutter/material.dart';
import '../data/questions_data.dart';
import '../models/question.dart';
import '../models/quiz_result.dart';
import '../utils/storage_helper.dart';

class QuizViewModel extends ChangeNotifier {
  final List<Question> _allQuestions = questions;
  late List<Question> _quizQuestions;

  int _currentIndex = 0;
  int _score = 0;
  bool _isFinished = false;

  QuizViewModel() {
    _generateQuiz();
  }

  int get currentIndex => _currentIndex;
  int get score => _score;
  bool get isFinished => _isFinished;
  int get totalQuestions => _quizQuestions.length;
  Question get currentQuestion => _quizQuestions[_currentIndex];

  void _generateQuiz() {
    final shuffled = List<Question>.from(_allQuestions)..shuffle(Random());
    _quizQuestions = shuffled.take(5).toList();
  }

  void answerQuestion(int selectedIndex) {
    if (_quizQuestions[_currentIndex].correctIndex == selectedIndex) {
      _score++;
    }

    if (_currentIndex < _quizQuestions.length - 1) {
      _currentIndex++;
    } else {
      _isFinished = true;
    }

    notifyListeners();
  }

  void saveResult() {
    final result = QuizResult(
      score: _score,
      total: _quizQuestions.length,
      date: DateTime.now(),
    );
    StorageHelper.saveResult(result);
  }

  void reset() {
    _currentIndex = 0;
    _score = 0;
    _isFinished = false;
    _generateQuiz();
    notifyListeners();
  }
}
