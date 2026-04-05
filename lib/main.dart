import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pokeshouts/Services/answer_picked/answer_picked_bloc.dart';
import 'package:pokeshouts/Services/change_scale/change_scale_bloc.dart';
import 'package:pokeshouts/Services/pokemon_loaded/pokemon_loaded_bloc.dart';
import 'package:pokeshouts/Services/round_timer/round_timer_bloc.dart';
import 'package:pokeshouts/Services/shout_manager/shout_manager_bloc.dart';
import 'package:pokeshouts/Views/easy_mode.dart';
import 'package:pokeshouts/Views/main_menu.dart';
import 'package:pokeshouts/features/test_pokemons/presentation/pages/test_pokemon_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokeshouts/injection_container.dart';
import 'package:pokeshouts/l10n/app_localizations.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

  InjectionContainer.init();

  runApp(const PokeShoutsApp());
}

class PokeShoutsApp extends StatelessWidget {
  const PokeShoutsApp({Key? key}) : super(key: key);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => ShoutManagerBloc()),
        BlocProvider(create: (context) => PokemonLoadedBloc(context.read<ShoutManagerBloc>())),
        BlocProvider(create: (context) => AnswerPickedBloc(context.read<PokemonLoadedBloc>())),
        BlocProvider(create: (context) => ChangeScaleBloc()),
        BlocProvider(create: (context) => RoundTimerBloc()),
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: ThemeData(primarySwatch: Colors.blue, fontFamily: 'PokemonWriting'),
        initialRoute: '/',
        routes: {
          '/': (context) => const MainMenuPage(),
          '/easy': (context) => EasyModePage(),
          '/test': (context) => const TestPokemonPage(),
        },
      ),
    );
  }
}
