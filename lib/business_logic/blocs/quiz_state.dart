import '../../data/models/quiz_model.dart';

abstract class QuizState {
  final List<Question> questions = Question.getQuestions();
}

class QuizInitial extends QuizState {}

class QuizInProgress extends QuizState {
  final int currentIndex;
  final List<bool> userResults;

  QuizInProgress({
    required this.currentIndex,
    required this.userResults,
  });

  Question get currentQuestion => questions[currentIndex];
  int get totalQuestions => questions.length;
}

class QuizFinished extends QuizState {
  final List<bool> userResults;

  QuizFinished({required this.userResults});

  int get score => userResults.where((r) => r).length;
  int get totalQuestions => questions.length;
}
