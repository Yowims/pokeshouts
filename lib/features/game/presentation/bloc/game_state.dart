part of 'game_bloc.dart';

abstract class GameState extends Equatable {
  const GameState();

  @override
  List<Object> get props => [];
}

class GameInitial extends GameState {}

class GameCountdownStartedState extends GameState {
  final int countdown;

  const GameCountdownStartedState({required this.countdown});

  @override
  List<Object> get props => [countdown];
}

class GameCountdownFinishedState extends GameState {}
