part of 'answer_picked_bloc.dart';

sealed class AnswerPickedEvent extends Equatable {
  const AnswerPickedEvent();

  @override
  List<Object> get props => [];
}

class OnRightAnswerPickedEvent extends AnswerPickedEvent {
  final int score;
  final Difficulty difficulty;
  const OnRightAnswerPickedEvent({required this.score, required this.difficulty});

  @override
  List<Object> get props => [score, difficulty];
}

class OnWrongAnswerPickedEvent extends AnswerPickedEvent {
  final int score;
  final Difficulty difficulty;
  const OnWrongAnswerPickedEvent({required this.score, required this.difficulty});

  @override
  List<Object> get props => [score, difficulty];
}

class OnLeaveQuizEvent extends AnswerPickedEvent {
  const OnLeaveQuizEvent();
}

class OnResetAnswerPickedEvent extends AnswerPickedEvent {
  const OnResetAnswerPickedEvent();
}
