part of 'game_bloc.dart';

abstract class GameEvent extends Equatable {
  const GameEvent();

  @override
  List<Object> get props => [];
}

class GameStartCountdownEvent extends GameEvent {}

class GameFinishCountdownEvent extends GameEvent {}
