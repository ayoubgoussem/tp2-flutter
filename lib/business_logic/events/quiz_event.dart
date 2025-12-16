abstract class QuizEvent {}

class AnswerQuestion extends QuizEvent {
  final bool userChoice;
  
  AnswerQuestion(this.userChoice);
}

class RestartQuiz extends QuizEvent {}
