import 'package:flutter/foundation.dart';
import '../models/quiz_model.dart';

class QuizProvider extends ChangeNotifier {
  final List<Question> _questions = Question.getQuestions();
  int _currentIndex = 0;
  final List<bool> _userResults = [];
  bool _isFinished = false;

  List<Question> get questions => _questions;
  int get currentIndex => _currentIndex;
  Question get currentQuestion => _questions[_currentIndex];
  List<bool> get userResults => _userResults;
  bool get isFinished => _isFinished;
  int get totalQuestions => _questions.length;
  int get score => _userResults.where((r) => r).length;

  void answerQuestion(bool userChoice) {
    final question = _questions[_currentIndex];
    final isGood = (userChoice == question.isCorrect);
    _userResults.add(isGood);

    if (_currentIndex < _questions.length - 1) {
      _currentIndex++;
      notifyListeners();
    } else {
      _isFinished = true;
      notifyListeners();
    }
  }

  void resetQuiz() {
    _currentIndex = 0;
    _userResults.clear();
    _isFinished = false;
    notifyListeners();
  }
}
