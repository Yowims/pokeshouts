import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pokeshouts/Views/Helpers/design_helper.dart';
import 'package:pokeshouts/conf/app_conf.dart';
import 'package:pokeshouts/l10n/app_localizations.dart';

class MainMenuPage extends StatefulWidget {
  const MainMenuPage({Key? key}) : super(key: key);

  @override
  State<MainMenuPage> createState() => _MainMenuPageState();
}

class _MainMenuPageState extends State<MainMenuPage> {
  @override
  Widget build(BuildContext context) {
    double scale = 0.4;

    final List<MainMenuNavigationItem> items = [
      MainMenuNavigationItem(
        title: AppLocalizations.of(context)!.easy_mode,
        asssetName: "assets/images/pokeball.png",
        route: AppConf.easyModeRoute,
        difficulty: Difficulty.easy,
      ),
      MainMenuNavigationItem(
        title: AppLocalizations.of(context)!.medium_mode,
        asssetName: "assets/images/superball.png",
        route: AppConf.mediumModeRoute,
        difficulty: Difficulty.medium,
      ),
      MainMenuNavigationItem(
        title: AppLocalizations.of(context)!.hard_mode,
        asssetName: "assets/images/ultraball.png",
        route: AppConf.hardModeRoute,
        difficulty: Difficulty.hard,
      ),
      MainMenuNavigationItem(
        title: AppLocalizations.of(context)!.extreme_mode,
        asssetName: "assets/images/masterball.png",
        route: AppConf.extremeModeRoute,
        difficulty: Difficulty.extreme,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        flexibleSpace: SizedBox(height: 150, child: Center(child: DesignHelper.titleText())),
      ),
      body: Center(
        child: GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 4,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
          itemBuilder: (context, index) {
            MainMenuNavigationItem item = items[index];
            return GestureDetector(
              onTap: () {
                try {
                  showInfoDialog(context, item);
                } catch (error) {
                  showDialog(
                    context: context,
                    builder: ((_) {
                      return AlertDialog(content: Text(AppLocalizations.of(context)!.coming_soon));
                    }),
                  );
                }
              },
              child: Column(
                children: [
                  Image.asset(item.asssetName, width: MediaQuery.of(context).size.width * scale),
                  Text(item.title, style: DesignHelper.gridTextStyle(context)),
                ],
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).pushNamed(AppConf.testPokemonsRoute);
        },
        child: SvgPicture.asset("assets/images/Pokedex.svg", semanticsLabel: "Pokedex Logo"),
      ),
    );
  }

  Future<dynamic> showInfoDialog(BuildContext context, MainMenuNavigationItem item) {
    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(item.title),
          content: buildBodyFromDifficulty(context, item.difficulty),
          actions: [
            ElevatedButton(onPressed: () => Navigator.of(context).pop(), child: Text(AppLocalizations.of(context)!.cancel)),
            ElevatedButton(onPressed: () => Navigator.of(context).pushNamed(item.route), child: Text(AppLocalizations.of(context)!.ok)),
          ],
        );
      },
    );
  }

  Widget buildBodyFromDifficulty(BuildContext context, Difficulty difficulty) {
    if (difficulty == Difficulty.easy) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Expanded(
            child: DefaultTabController(
              length: 2,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const TabBar(tabs: [Icon(Icons.arrow_back_ios), Icon(Icons.arrow_forward_ios)]),
                  Expanded(
                    child: TabBarView(
                      children: [
                        Center(child: Text(AppLocalizations.of(context)!.easy_mode_desc_1)),
                        Center(child: Text(AppLocalizations.of(context)!.easy_mode_desc_2)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      );
    } else if (difficulty == Difficulty.medium) {
      return Column(children: [Text(AppLocalizations.of(context)!.medium_mode_desc)]);
    } else if (difficulty == Difficulty.hard) {
      return Column(children: [Text(AppLocalizations.of(context)!.hard_mode_desc)]);
    } else if (difficulty == Difficulty.extreme) {
      return Column(children: [Text(AppLocalizations.of(context)!.extreme_mode_desc)]);
    } else {
      return const SizedBox.shrink();
    }
  }
}

class MainMenuNavigationItem {
  final String title;
  final String asssetName;
  final String route;
  final Difficulty difficulty;

  MainMenuNavigationItem({required this.title, required this.asssetName, required this.route, required this.difficulty});
}
