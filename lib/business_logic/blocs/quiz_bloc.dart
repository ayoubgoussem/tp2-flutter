import 'package:flutter_bloc/flutter_bloc.dart';
import '../events/quiz_event.dart';
import 'quiz_state.dart';

class QuizBloc extends Bloc<QuizEvent, QuizState> {
  QuizBloc() : super(QuizInitial()) {
    on<AnswerQuestion>(_onAnswerQuestion);
    on<RestartQuiz>(_onRestartQuiz);
    
    add(RestartQuiz());
  }

  void _onAnswerQuestion(AnswerQuestion event, Emitter<QuizState> emit) {
    if (state is QuizInProgress) {
      final currentState = state as QuizInProgress;
      final question = currentState.currentQuestion;
      final isGood = (event.userChoice == question.isCorrect);
      
      final newResults = List<bool>.from(currentState.userResults)..add(isGood);
      
      if (currentState.currentIndex < currentState.totalQuestions - 1) {
        emit(QuizInProgress(
          currentIndex: currentState.currentIndex + 1,
          userResults: newResults,
        ));
      } else {
        emit(QuizFinished(userResults: newResults));
      }
    }
  }

  void _onRestartQuiz(RestartQuiz event, Emitter<QuizState> emit) {
    emit(QuizInProgress(
      currentIndex: 0,
      userResults: [],
    ));
  }
}
