import 'package:diacritic/diacritic.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:just_audio/just_audio.dart';
import 'package:pokeshouts/Models/pokemon.dart';
import 'package:pokeshouts/Views/Components/waiting_indicator.dart';
import 'package:pokeshouts/Views/Helpers/pokedex_helper.dart';
import 'package:pokeshouts/features/test_pokemons/presentation/bloc/test_pokemons_bloc.dart';
import 'package:pokeshouts/injection_container.dart';

class TestPokemonPage extends StatefulWidget {
  const TestPokemonPage({Key? key}) : super(key: key);

  @override
  State<TestPokemonPage> createState() => _TestPokemonPageState();
}

class _TestPokemonPageState extends State<TestPokemonPage> {
  AudioPlayer audioPlugin = AudioPlayer();

  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider<TestPokemonsBloc>(
      create: (context) => sl<TestPokemonsBloc>(),
      child: BlocBuilder<TestPokemonsBloc, TestPokemonsState>(
        builder: (context, state) {
          if (state is TestPokemonsInitial) {
            context.read<TestPokemonsBloc>().add(TestPokemonsLoadEvent());
          }
          return Scaffold(
            appBar: AppBar(
              bottom: PreferredSize(
                preferredSize: const Size.fromHeight(50),
                child: TextField(
                  controller: _searchController,
                  decoration: const InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    hintText: 'Pkmn ID (ex : 350)',
                    suffixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(borderSide: BorderSide()),
                  ),
                  onChanged: (value) {
                    String pureValue = removeDiacritics(value).toLowerCase();
                    final int? index = int.tryParse(pureValue);
                    if (index != null && index > PokedexHelper.pokedex.length) {
                      pureValue = "";
                    }

                    context.read<TestPokemonsBloc>().add(TestPokemonsSearchEvent(value: pureValue));
                  },
                ),
              ),
            ),
            body: state is TestPokemonsLoadedState
                ? Scrollbar(
                    child: GridView.builder(
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 4),
                      itemCount: state.pokemonImages.length,
                      cacheExtent: 1500,
                      itemBuilder: (context, index) {
                        final Pokemon pkmn = state.pokemonImages[index];
                        return Padding(
                          padding: const EdgeInsets.all(4),
                          child: Material(
                            clipBehavior: Clip.antiAlias,
                            borderRadius: .circular(15),
                            color: Colors.grey.shade300,
                            child: InkWell(
                              onTap: () {
                                showDialog(
                                  context: context,
                                  builder: (context) {
                                    return AlertDialog(
                                      title: Column(
                                        children: [
                                          Text(pkmn.name, textAlign: TextAlign.center, style: const TextStyle(fontSize: 20)),
                                          const Divider(),
                                        ],
                                      ),
                                      content: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Image.asset(pkmn.imageUrl),
                                          IconButton(
                                            onPressed: () async {
                                              await audioPlugin.setAudioSource(AudioSource.uri(Uri.parse(pkmn.shoutUrl)));
                                              await audioPlugin.play();
                                              await audioPlugin.stop();
                                            },
                                            icon: const Icon(Icons.play_arrow_rounded, size: 48),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                );
                              },
                              child: Padding(
                                padding: const EdgeInsets.all(4),
                                child: Image.asset(pkmn.imageUrl, fit: BoxFit.contain),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  )
                : const WaitingIndicator(),
          );
        },
      ),
    );
  }
}
