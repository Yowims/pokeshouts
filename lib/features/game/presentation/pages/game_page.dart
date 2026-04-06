import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokeshouts/Services/answer_picked/answer_picked_bloc.dart';
import 'package:pokeshouts/Services/pokemon_loaded/pokemon_loaded_bloc.dart';
import 'package:pokeshouts/Services/round_timer/round_timer_bloc.dart';
import 'package:pokeshouts/Views/Components/playable_sound_pokeball.dart';
import 'package:pokeshouts/Views/Components/poke_scaffold.dart';
import 'package:pokeshouts/Views/Components/pokemon_choice_grid.dart';
import 'package:pokeshouts/Views/Helpers/design_helper.dart';
import 'package:pokeshouts/conf/app_conf.dart';
import 'package:pokeshouts/features/game/presentation/bloc/game_bloc.dart';
import 'package:pokeshouts/injection_container.dart';
import 'package:pokeshouts/l10n/app_localizations.dart';

class GamePage extends StatelessWidget {
  GamePage({Key? key, required this.difficulty}) : super(key: key);

  final Difficulty difficulty;

  final ValueNotifier<int> countdownNotifier = ValueNotifier(3);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<GameBloc>(),
      child: BlocBuilder<GameBloc, GameState>(
        builder: (context, state) {
          return PopScope(
            canPop: false,
            onPopInvokedWithResult: (didPop, _) {
              if (didPop) {
                return;
              }

              showDialog(
                context: context,
                builder: (context) {
                  return CupertinoAlertDialog(
                    title: Text(AppLocalizations.of(context)!.go_to_menu),
                    content: Text(AppLocalizations.of(context)!.lose_progress),
                    actions: [
                      TextButton(
                        onPressed: () {
                          context.read<AnswerPickedBloc>().add(const OnLeaveQuizEvent());
                          Navigator.of(context).popUntil((route) => route.isFirst);
                        },
                        child: const Text("OK"),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pop(false);
                        },
                        child: Text(AppLocalizations.of(context)!.cancel),
                      ),
                    ],
                  );
                },
              );
            },
            child: ValueListenableBuilder(
              valueListenable: countdownNotifier,
              builder: (context, value, child) {
                if (value > 0) {
                  return countdownScaffold(context, value, difficulty);
                } else {
                  return easyScaffold(context, difficulty);
                }
              },
            ),
          );
        },
      ),
    );
  }

  Widget countdownScaffold(BuildContext context, int value, Difficulty difficulty) {
    Future.delayed(Duration(seconds: 1), () {
      countdownNotifier.value = countdownNotifier.value - 1;
    });
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            PlayableSoundPokeball(difficulty: difficulty),
            const SizedBox(height: 20),

            Text(value.toString(), style: TextStyle(fontSize: 40)),
          ],
        ),
      ),
    );
  }

  Widget easyScaffold(BuildContext context, Difficulty difficulty) {
    context.read<PokemonLoadedBloc>().add(OnPokemonLoadedRequestEvent(difficulty: difficulty));
    context.read<RoundTimerBloc>().add(ResetTimerEvent());
    return PokeScaffold(
      appBar: AppBar(centerTitle: true, title: Text(AppLocalizations.of(context)!.easy_mode, style: DesignHelper.titleStyle())),
      dialog: AlertDialog(
        title: const Text("Temps écoulé !"),
        content: BlocBuilder<AnswerPickedBloc, AnswerPickedState>(
          builder: (context, state) {
            return Text(
              "Le temps imparti pour cette manche est écoulé.\nVous avez marqué ${context.read<AnswerPickedBloc>().score} points.\nFélicitations !",
            );
          },
        ),
        actions: [
          TextButton(
            onPressed: () {
              context.read<AnswerPickedBloc>().add(const OnLeaveQuizEvent());
              Navigator.of(context).popUntil((route) => route.isFirst);
            },
            child: const Text("OK"),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            BlocBuilder<AnswerPickedBloc, AnswerPickedState>(
              builder: (context, state) {
                return Text("Score: ${context.read<AnswerPickedBloc>().score} pts");
              },
            ),
            PlayableSoundPokeball(difficulty: difficulty),
            const SizedBox(height: 20),
            PokemonChoiceGrid(difficulty: difficulty),
          ],
        ),
      ),
    );
  }
}
