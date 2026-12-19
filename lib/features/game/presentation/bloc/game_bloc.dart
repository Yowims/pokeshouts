import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'game_event.dart';
part 'game_state.dart';

class GameBloc extends Bloc<GameEvent, GameState> {
  GameBloc() : super(GameInitial()) {
    on<GameStartCountdownEvent>((event, emit) {
      countdown = Timer.periodic(const Duration(seconds: 1), (_) {
        emit(GameCountdownStartedState(countdown: state is GameCountdownStartedState ? (state as GameCountdownStartedState).countdown - 1 : 3));
      });
    });

    on<GameFinishCountdownEvent>((event, emit) {
      countdown?.cancel();
      emit(GameCountdownFinishedState());
    });
  }

  Timer? countdown;
}
