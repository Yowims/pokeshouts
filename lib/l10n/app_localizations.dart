import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fr'),
  ];

  /// No description provided for @easy_mode.
  ///
  /// In en, this message translates to:
  /// **'Easy'**
  String get easy_mode;

  /// No description provided for @easy_mode_desc_1.
  ///
  /// In en, this message translates to:
  /// **'In Easy mode, a grid of 4 Pokemon among all available Pokedex (until 9G included) will be displayed on screen. You have 60 seconds to find as more Pokemon as possible, without any penalty.'**
  String get easy_mode_desc_1;

  /// No description provided for @easy_mode_desc_2.
  ///
  /// In en, this message translates to:
  /// **'You can press the Pokeball as many times as you want to replay the shout. A mode oriented for beginners or to get the mindset. Good luck !'**
  String get easy_mode_desc_2;

  /// No description provided for @medium_mode.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get medium_mode;

  /// No description provided for @medium_mode_desc.
  ///
  /// In en, this message translates to:
  /// **'In Medium mode, things are getting harder : 9G won\'t be available, and we can only replay the shout 3 times per round. Feeling ready ?'**
  String get medium_mode_desc;

  /// No description provided for @hard_mode.
  ///
  /// In en, this message translates to:
  /// **'Hard'**
  String get hard_mode;

  /// No description provided for @hard_mode_desc.
  ///
  /// In en, this message translates to:
  /// **'Even more difficulty in Hard mode : This time you\'ll be limited to 6G max, and only ONE replay per round ! This is getting serious !'**
  String get hard_mode_desc;

  /// No description provided for @extreme_mode.
  ///
  /// In en, this message translates to:
  /// **'Extreme'**
  String get extreme_mode;

  /// No description provided for @extreme_mode_desc.
  ///
  /// In en, this message translates to:
  /// **'The most difficult mode : Pokemons are limited to 4G, you won\'t be able to replay the shout, and shouts are coming from Diamond & Pearl versions !!! The worthiest challenge !'**
  String get extreme_mode_desc;

  /// No description provided for @whos_that_shout.
  ///
  /// In en, this message translates to:
  /// **'Which Pokemon has this shout?'**
  String get whos_that_shout;

  /// No description provided for @congrats.
  ///
  /// In en, this message translates to:
  /// **'Congrats!'**
  String get congrats;

  /// No description provided for @too_bad.
  ///
  /// In en, this message translates to:
  /// **'Too bad...'**
  String get too_bad;

  /// No description provided for @right_choice.
  ///
  /// In en, this message translates to:
  /// **'It was the right choice! You gain '**
  String get right_choice;

  /// No description provided for @wrong_choice.
  ///
  /// In en, this message translates to:
  /// **'Sorry, wrong choice. You don\'t gain any points on this round.'**
  String get wrong_choice;

  /// No description provided for @coming_soon.
  ///
  /// In en, this message translates to:
  /// **'Coming soon!'**
  String get coming_soon;

  /// No description provided for @not_implemented_pokemon.
  ///
  /// In en, this message translates to:
  /// **'This Pokémon does not exist or is not yet added to the game.'**
  String get not_implemented_pokemon;

  /// No description provided for @go_to_menu.
  ///
  /// In en, this message translates to:
  /// **'Go back to main menu ?'**
  String get go_to_menu;

  /// No description provided for @lose_progress.
  ///
  /// In en, this message translates to:
  /// **'If you go back, you will lose all you progress. Are you sure ?'**
  String get lose_progress;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @start.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get start;

  /// No description provided for @pkmn_0001.
  ///
  /// In en, this message translates to:
  /// **'Bulbasaur'**
  String get pkmn_0001;

  /// No description provided for @pkmn_0002.
  ///
  /// In en, this message translates to:
  /// **'Ivysaur'**
  String get pkmn_0002;

  /// No description provided for @pkmn_0003.
  ///
  /// In en, this message translates to:
  /// **'Venusaur'**
  String get pkmn_0003;

  /// No description provided for @pkmn_0004.
  ///
  /// In en, this message translates to:
  /// **'Charmander'**
  String get pkmn_0004;

  /// No description provided for @pkmn_0005.
  ///
  /// In en, this message translates to:
  /// **'Charmeleon'**
  String get pkmn_0005;

  /// No description provided for @pkmn_0006.
  ///
  /// In en, this message translates to:
  /// **'Charizard'**
  String get pkmn_0006;

  /// No description provided for @pkmn_0007.
  ///
  /// In en, this message translates to:
  /// **'Squirtle'**
  String get pkmn_0007;

  /// No description provided for @pkmn_0008.
  ///
  /// In en, this message translates to:
  /// **'Wartortle'**
  String get pkmn_0008;

  /// No description provided for @pkmn_0009.
  ///
  /// In en, this message translates to:
  /// **'Blastoise'**
  String get pkmn_0009;

  /// No description provided for @pkmn_0010.
  ///
  /// In en, this message translates to:
  /// **'Caterpie'**
  String get pkmn_0010;

  /// No description provided for @pkmn_0011.
  ///
  /// In en, this message translates to:
  /// **'Metapod'**
  String get pkmn_0011;

  /// No description provided for @pkmn_0012.
  ///
  /// In en, this message translates to:
  /// **'Butterfree'**
  String get pkmn_0012;

  /// No description provided for @pkmn_0013.
  ///
  /// In en, this message translates to:
  /// **'Weedle'**
  String get pkmn_0013;

  /// No description provided for @pkmn_0014.
  ///
  /// In en, this message translates to:
  /// **'Kakuna'**
  String get pkmn_0014;

  /// No description provided for @pkmn_0015.
  ///
  /// In en, this message translates to:
  /// **'Beedrill'**
  String get pkmn_0015;

  /// No description provided for @pkmn_0016.
  ///
  /// In en, this message translates to:
  /// **'Pidgey'**
  String get pkmn_0016;

  /// No description provided for @pkmn_0017.
  ///
  /// In en, this message translates to:
  /// **'Pidgeotto'**
  String get pkmn_0017;

  /// No description provided for @pkmn_0018.
  ///
  /// In en, this message translates to:
  /// **'Pidgeot'**
  String get pkmn_0018;

  /// No description provided for @pkmn_0019.
  ///
  /// In en, this message translates to:
  /// **'Rattata'**
  String get pkmn_0019;

  /// No description provided for @pkmn_0020.
  ///
  /// In en, this message translates to:
  /// **'Raticate'**
  String get pkmn_0020;

  /// No description provided for @pkmn_0021.
  ///
  /// In en, this message translates to:
  /// **'Spearow'**
  String get pkmn_0021;

  /// No description provided for @pkmn_0022.
  ///
  /// In en, this message translates to:
  /// **'Fearow'**
  String get pkmn_0022;

  /// No description provided for @pkmn_0023.
  ///
  /// In en, this message translates to:
  /// **'Ekans'**
  String get pkmn_0023;

  /// No description provided for @pkmn_0024.
  ///
  /// In en, this message translates to:
  /// **'Arbok'**
  String get pkmn_0024;

  /// No description provided for @pkmn_0025.
  ///
  /// In en, this message translates to:
  /// **'Pikachu'**
  String get pkmn_0025;

  /// No description provided for @pkmn_0026.
  ///
  /// In en, this message translates to:
  /// **'Raichu'**
  String get pkmn_0026;

  /// No description provided for @pkmn_0027.
  ///
  /// In en, this message translates to:
  /// **'Sandshrew'**
  String get pkmn_0027;

  /// No description provided for @pkmn_0028.
  ///
  /// In en, this message translates to:
  /// **'Sandslash'**
  String get pkmn_0028;

  /// No description provided for @pkmn_0029.
  ///
  /// In en, this message translates to:
  /// **'Nidoran?'**
  String get pkmn_0029;

  /// No description provided for @pkmn_0030.
  ///
  /// In en, this message translates to:
  /// **'Nidorina'**
  String get pkmn_0030;

  /// No description provided for @pkmn_0031.
  ///
  /// In en, this message translates to:
  /// **'Nidoqueen'**
  String get pkmn_0031;

  /// No description provided for @pkmn_0032.
  ///
  /// In en, this message translates to:
  /// **'Nidoran?'**
  String get pkmn_0032;

  /// No description provided for @pkmn_0033.
  ///
  /// In en, this message translates to:
  /// **'Nidorino'**
  String get pkmn_0033;

  /// No description provided for @pkmn_0034.
  ///
  /// In en, this message translates to:
  /// **'Nidoking'**
  String get pkmn_0034;

  /// No description provided for @pkmn_0035.
  ///
  /// In en, this message translates to:
  /// **'Clefairy'**
  String get pkmn_0035;

  /// No description provided for @pkmn_0036.
  ///
  /// In en, this message translates to:
  /// **'Clefable'**
  String get pkmn_0036;

  /// No description provided for @pkmn_0037.
  ///
  /// In en, this message translates to:
  /// **'Vulpix'**
  String get pkmn_0037;

  /// No description provided for @pkmn_0038.
  ///
  /// In en, this message translates to:
  /// **'Ninetales'**
  String get pkmn_0038;

  /// No description provided for @pkmn_0039.
  ///
  /// In en, this message translates to:
  /// **'Jigglypuff'**
  String get pkmn_0039;

  /// No description provided for @pkmn_0040.
  ///
  /// In en, this message translates to:
  /// **'Wigglytuff'**
  String get pkmn_0040;

  /// No description provided for @pkmn_0041.
  ///
  /// In en, this message translates to:
  /// **'Zubat'**
  String get pkmn_0041;

  /// No description provided for @pkmn_0042.
  ///
  /// In en, this message translates to:
  /// **'Golbat'**
  String get pkmn_0042;

  /// No description provided for @pkmn_0043.
  ///
  /// In en, this message translates to:
  /// **'Oddish'**
  String get pkmn_0043;

  /// No description provided for @pkmn_0044.
  ///
  /// In en, this message translates to:
  /// **'Gloom'**
  String get pkmn_0044;

  /// No description provided for @pkmn_0045.
  ///
  /// In en, this message translates to:
  /// **'Vileplume'**
  String get pkmn_0045;

  /// No description provided for @pkmn_0046.
  ///
  /// In en, this message translates to:
  /// **'Paras'**
  String get pkmn_0046;

  /// No description provided for @pkmn_0047.
  ///
  /// In en, this message translates to:
  /// **'Parasect'**
  String get pkmn_0047;

  /// No description provided for @pkmn_0048.
  ///
  /// In en, this message translates to:
  /// **'Venonat'**
  String get pkmn_0048;

  /// No description provided for @pkmn_0049.
  ///
  /// In en, this message translates to:
  /// **'Venomoth'**
  String get pkmn_0049;

  /// No description provided for @pkmn_0050.
  ///
  /// In en, this message translates to:
  /// **'Diglett'**
  String get pkmn_0050;

  /// No description provided for @pkmn_0051.
  ///
  /// In en, this message translates to:
  /// **'Dugtrio'**
  String get pkmn_0051;

  /// No description provided for @pkmn_0052.
  ///
  /// In en, this message translates to:
  /// **'Meowth'**
  String get pkmn_0052;

  /// No description provided for @pkmn_0053.
  ///
  /// In en, this message translates to:
  /// **'Persian'**
  String get pkmn_0053;

  /// No description provided for @pkmn_0054.
  ///
  /// In en, this message translates to:
  /// **'Psyduck'**
  String get pkmn_0054;

  /// No description provided for @pkmn_0055.
  ///
  /// In en, this message translates to:
  /// **'Golduck'**
  String get pkmn_0055;

  /// No description provided for @pkmn_0056.
  ///
  /// In en, this message translates to:
  /// **'Mankey'**
  String get pkmn_0056;

  /// No description provided for @pkmn_0057.
  ///
  /// In en, this message translates to:
  /// **'Primeape'**
  String get pkmn_0057;

  /// No description provided for @pkmn_0058.
  ///
  /// In en, this message translates to:
  /// **'Growlithe'**
  String get pkmn_0058;

  /// No description provided for @pkmn_0059.
  ///
  /// In en, this message translates to:
  /// **'Arcanine'**
  String get pkmn_0059;

  /// No description provided for @pkmn_0060.
  ///
  /// In en, this message translates to:
  /// **'Poliwag'**
  String get pkmn_0060;

  /// No description provided for @pkmn_0061.
  ///
  /// In en, this message translates to:
  /// **'Poliwhirl'**
  String get pkmn_0061;

  /// No description provided for @pkmn_0062.
  ///
  /// In en, this message translates to:
  /// **'Poliwrath'**
  String get pkmn_0062;

  /// No description provided for @pkmn_0063.
  ///
  /// In en, this message translates to:
  /// **'Abra'**
  String get pkmn_0063;

  /// No description provided for @pkmn_0064.
  ///
  /// In en, this message translates to:
  /// **'Kadabra'**
  String get pkmn_0064;

  /// No description provided for @pkmn_0065.
  ///
  /// In en, this message translates to:
  /// **'Alakazam'**
  String get pkmn_0065;

  /// No description provided for @pkmn_0066.
  ///
  /// In en, this message translates to:
  /// **'Machop'**
  String get pkmn_0066;

  /// No description provided for @pkmn_0067.
  ///
  /// In en, this message translates to:
  /// **'Machoke'**
  String get pkmn_0067;

  /// No description provided for @pkmn_0068.
  ///
  /// In en, this message translates to:
  /// **'Machamp'**
  String get pkmn_0068;

  /// No description provided for @pkmn_0069.
  ///
  /// In en, this message translates to:
  /// **'Bellsprout'**
  String get pkmn_0069;

  /// No description provided for @pkmn_0070.
  ///
  /// In en, this message translates to:
  /// **'Weepinbell'**
  String get pkmn_0070;

  /// No description provided for @pkmn_0071.
  ///
  /// In en, this message translates to:
  /// **'Victreebel'**
  String get pkmn_0071;

  /// No description provided for @pkmn_0072.
  ///
  /// In en, this message translates to:
  /// **'Tentacool'**
  String get pkmn_0072;

  /// No description provided for @pkmn_0073.
  ///
  /// In en, this message translates to:
  /// **'Tentacruel'**
  String get pkmn_0073;

  /// No description provided for @pkmn_0074.
  ///
  /// In en, this message translates to:
  /// **'Geodude'**
  String get pkmn_0074;

  /// No description provided for @pkmn_0075.
  ///
  /// In en, this message translates to:
  /// **'Graveler'**
  String get pkmn_0075;

  /// No description provided for @pkmn_0076.
  ///
  /// In en, this message translates to:
  /// **'Golem'**
  String get pkmn_0076;

  /// No description provided for @pkmn_0077.
  ///
  /// In en, this message translates to:
  /// **'Ponyta'**
  String get pkmn_0077;

  /// No description provided for @pkmn_0078.
  ///
  /// In en, this message translates to:
  /// **'Rapidash'**
  String get pkmn_0078;

  /// No description provided for @pkmn_0079.
  ///
  /// In en, this message translates to:
  /// **'Slowpoke'**
  String get pkmn_0079;

  /// No description provided for @pkmn_0080.
  ///
  /// In en, this message translates to:
  /// **'Slowbro'**
  String get pkmn_0080;

  /// No description provided for @pkmn_0081.
  ///
  /// In en, this message translates to:
  /// **'Magnemite'**
  String get pkmn_0081;

  /// No description provided for @pkmn_0082.
  ///
  /// In en, this message translates to:
  /// **'Magneton'**
  String get pkmn_0082;

  /// No description provided for @pkmn_0083.
  ///
  /// In en, this message translates to:
  /// **'Farfetch\'d'**
  String get pkmn_0083;

  /// No description provided for @pkmn_0084.
  ///
  /// In en, this message translates to:
  /// **'Doduo'**
  String get pkmn_0084;

  /// No description provided for @pkmn_0085.
  ///
  /// In en, this message translates to:
  /// **'Dodrio'**
  String get pkmn_0085;

  /// No description provided for @pkmn_0086.
  ///
  /// In en, this message translates to:
  /// **'Seel'**
  String get pkmn_0086;

  /// No description provided for @pkmn_0087.
  ///
  /// In en, this message translates to:
  /// **'Dewgong'**
  String get pkmn_0087;

  /// No description provided for @pkmn_0088.
  ///
  /// In en, this message translates to:
  /// **'Grimer'**
  String get pkmn_0088;

  /// No description provided for @pkmn_0089.
  ///
  /// In en, this message translates to:
  /// **'Muk'**
  String get pkmn_0089;

  /// No description provided for @pkmn_0090.
  ///
  /// In en, this message translates to:
  /// **'Shellder'**
  String get pkmn_0090;

  /// No description provided for @pkmn_0091.
  ///
  /// In en, this message translates to:
  /// **'Cloyster'**
  String get pkmn_0091;

  /// No description provided for @pkmn_0092.
  ///
  /// In en, this message translates to:
  /// **'Gastly'**
  String get pkmn_0092;

  /// No description provided for @pkmn_0093.
  ///
  /// In en, this message translates to:
  /// **'Haunter'**
  String get pkmn_0093;

  /// No description provided for @pkmn_0094.
  ///
  /// In en, this message translates to:
  /// **'Gengar'**
  String get pkmn_0094;

  /// No description provided for @pkmn_0095.
  ///
  /// In en, this message translates to:
  /// **'Onix'**
  String get pkmn_0095;

  /// No description provided for @pkmn_0096.
  ///
  /// In en, this message translates to:
  /// **'Drowzee'**
  String get pkmn_0096;

  /// No description provided for @pkmn_0097.
  ///
  /// In en, this message translates to:
  /// **'Hypno'**
  String get pkmn_0097;

  /// No description provided for @pkmn_0098.
  ///
  /// In en, this message translates to:
  /// **'Krabby'**
  String get pkmn_0098;

  /// No description provided for @pkmn_0099.
  ///
  /// In en, this message translates to:
  /// **'Kingler'**
  String get pkmn_0099;

  /// No description provided for @pkmn_0100.
  ///
  /// In en, this message translates to:
  /// **'Voltorb'**
  String get pkmn_0100;

  /// No description provided for @pkmn_0101.
  ///
  /// In en, this message translates to:
  /// **'Electrode'**
  String get pkmn_0101;

  /// No description provided for @pkmn_0102.
  ///
  /// In en, this message translates to:
  /// **'Exeggcute'**
  String get pkmn_0102;

  /// No description provided for @pkmn_0103.
  ///
  /// In en, this message translates to:
  /// **'Exeggutor'**
  String get pkmn_0103;

  /// No description provided for @pkmn_0104.
  ///
  /// In en, this message translates to:
  /// **'Cubone'**
  String get pkmn_0104;

  /// No description provided for @pkmn_0105.
  ///
  /// In en, this message translates to:
  /// **'Marowak'**
  String get pkmn_0105;

  /// No description provided for @pkmn_0106.
  ///
  /// In en, this message translates to:
  /// **'Hitmonlee'**
  String get pkmn_0106;

  /// No description provided for @pkmn_0107.
  ///
  /// In en, this message translates to:
  /// **'Hitmonchan'**
  String get pkmn_0107;

  /// No description provided for @pkmn_0108.
  ///
  /// In en, this message translates to:
  /// **'Lickitung'**
  String get pkmn_0108;

  /// No description provided for @pkmn_0109.
  ///
  /// In en, this message translates to:
  /// **'Koffing'**
  String get pkmn_0109;

  /// No description provided for @pkmn_0110.
  ///
  /// In en, this message translates to:
  /// **'Weezing'**
  String get pkmn_0110;

  /// No description provided for @pkmn_0111.
  ///
  /// In en, this message translates to:
  /// **'Rhyhorn'**
  String get pkmn_0111;

  /// No description provided for @pkmn_0112.
  ///
  /// In en, this message translates to:
  /// **'Rhydon'**
  String get pkmn_0112;

  /// No description provided for @pkmn_0113.
  ///
  /// In en, this message translates to:
  /// **'Chansey'**
  String get pkmn_0113;

  /// No description provided for @pkmn_0114.
  ///
  /// In en, this message translates to:
  /// **'Tangela'**
  String get pkmn_0114;

  /// No description provided for @pkmn_0115.
  ///
  /// In en, this message translates to:
  /// **'Kangaskhan'**
  String get pkmn_0115;

  /// No description provided for @pkmn_0116.
  ///
  /// In en, this message translates to:
  /// **'Horsea'**
  String get pkmn_0116;

  /// No description provided for @pkmn_0117.
  ///
  /// In en, this message translates to:
  /// **'Seadra'**
  String get pkmn_0117;

  /// No description provided for @pkmn_0118.
  ///
  /// In en, this message translates to:
  /// **'Goldeen'**
  String get pkmn_0118;

  /// No description provided for @pkmn_0119.
  ///
  /// In en, this message translates to:
  /// **'Seaking'**
  String get pkmn_0119;

  /// No description provided for @pkmn_0120.
  ///
  /// In en, this message translates to:
  /// **'Staryu'**
  String get pkmn_0120;

  /// No description provided for @pkmn_0121.
  ///
  /// In en, this message translates to:
  /// **'Starmie'**
  String get pkmn_0121;

  /// No description provided for @pkmn_0122.
  ///
  /// In en, this message translates to:
  /// **'Mr. Mime'**
  String get pkmn_0122;

  /// No description provided for @pkmn_0123.
  ///
  /// In en, this message translates to:
  /// **'Scyther'**
  String get pkmn_0123;

  /// No description provided for @pkmn_0124.
  ///
  /// In en, this message translates to:
  /// **'Jynx'**
  String get pkmn_0124;

  /// No description provided for @pkmn_0125.
  ///
  /// In en, this message translates to:
  /// **'Electabuzz'**
  String get pkmn_0125;

  /// No description provided for @pkmn_0126.
  ///
  /// In en, this message translates to:
  /// **'Magmar'**
  String get pkmn_0126;

  /// No description provided for @pkmn_0127.
  ///
  /// In en, this message translates to:
  /// **'Pinsir'**
  String get pkmn_0127;

  /// No description provided for @pkmn_0128.
  ///
  /// In en, this message translates to:
  /// **'Tauros'**
  String get pkmn_0128;

  /// No description provided for @pkmn_0129.
  ///
  /// In en, this message translates to:
  /// **'Magikarp'**
  String get pkmn_0129;

  /// No description provided for @pkmn_0130.
  ///
  /// In en, this message translates to:
  /// **'Gyarados'**
  String get pkmn_0130;

  /// No description provided for @pkmn_0131.
  ///
  /// In en, this message translates to:
  /// **'Lapras'**
  String get pkmn_0131;

  /// No description provided for @pkmn_0132.
  ///
  /// In en, this message translates to:
  /// **'Ditto'**
  String get pkmn_0132;

  /// No description provided for @pkmn_0133.
  ///
  /// In en, this message translates to:
  /// **'Eevee'**
  String get pkmn_0133;

  /// No description provided for @pkmn_0134.
  ///
  /// In en, this message translates to:
  /// **'Vaporeon'**
  String get pkmn_0134;

  /// No description provided for @pkmn_0135.
  ///
  /// In en, this message translates to:
  /// **'Jolteon'**
  String get pkmn_0135;

  /// No description provided for @pkmn_0136.
  ///
  /// In en, this message translates to:
  /// **'Flareon'**
  String get pkmn_0136;

  /// No description provided for @pkmn_0137.
  ///
  /// In en, this message translates to:
  /// **'Porygon'**
  String get pkmn_0137;

  /// No description provided for @pkmn_0138.
  ///
  /// In en, this message translates to:
  /// **'Omanyte'**
  String get pkmn_0138;

  /// No description provided for @pkmn_0139.
  ///
  /// In en, this message translates to:
  /// **'Omastar'**
  String get pkmn_0139;

  /// No description provided for @pkmn_0140.
  ///
  /// In en, this message translates to:
  /// **'Kabuto'**
  String get pkmn_0140;

  /// No description provided for @pkmn_0141.
  ///
  /// In en, this message translates to:
  /// **'Kabutops'**
  String get pkmn_0141;

  /// No description provided for @pkmn_0142.
  ///
  /// In en, this message translates to:
  /// **'Aerodactyl'**
  String get pkmn_0142;

  /// No description provided for @pkmn_0143.
  ///
  /// In en, this message translates to:
  /// **'Snorlax'**
  String get pkmn_0143;

  /// No description provided for @pkmn_0144.
  ///
  /// In en, this message translates to:
  /// **'Articuno'**
  String get pkmn_0144;

  /// No description provided for @pkmn_0145.
  ///
  /// In en, this message translates to:
  /// **'Zapdos'**
  String get pkmn_0145;

  /// No description provided for @pkmn_0146.
  ///
  /// In en, this message translates to:
  /// **'Moltres'**
  String get pkmn_0146;

  /// No description provided for @pkmn_0147.
  ///
  /// In en, this message translates to:
  /// **'Dratini'**
  String get pkmn_0147;

  /// No description provided for @pkmn_0148.
  ///
  /// In en, this message translates to:
  /// **'Dragonair'**
  String get pkmn_0148;

  /// No description provided for @pkmn_0149.
  ///
  /// In en, this message translates to:
  /// **'Dragonite'**
  String get pkmn_0149;

  /// No description provided for @pkmn_0150.
  ///
  /// In en, this message translates to:
  /// **'Mewtwo'**
  String get pkmn_0150;

  /// No description provided for @pkmn_0151.
  ///
  /// In en, this message translates to:
  /// **'Mew'**
  String get pkmn_0151;

  /// No description provided for @pkmn_0152.
  ///
  /// In en, this message translates to:
  /// **'Chikorita'**
  String get pkmn_0152;

  /// No description provided for @pkmn_0153.
  ///
  /// In en, this message translates to:
  /// **'Bayleef'**
  String get pkmn_0153;

  /// No description provided for @pkmn_0154.
  ///
  /// In en, this message translates to:
  /// **'Meganium'**
  String get pkmn_0154;

  /// No description provided for @pkmn_0155.
  ///
  /// In en, this message translates to:
  /// **'Cyndaquil'**
  String get pkmn_0155;

  /// No description provided for @pkmn_0156.
  ///
  /// In en, this message translates to:
  /// **'Quilava'**
  String get pkmn_0156;

  /// No description provided for @pkmn_0157.
  ///
  /// In en, this message translates to:
  /// **'Typhlosion'**
  String get pkmn_0157;

  /// No description provided for @pkmn_0158.
  ///
  /// In en, this message translates to:
  /// **'Totodile'**
  String get pkmn_0158;

  /// No description provided for @pkmn_0159.
  ///
  /// In en, this message translates to:
  /// **'Croconaw'**
  String get pkmn_0159;

  /// No description provided for @pkmn_0160.
  ///
  /// In en, this message translates to:
  /// **'Feraligatr'**
  String get pkmn_0160;

  /// No description provided for @pkmn_0161.
  ///
  /// In en, this message translates to:
  /// **'Sentret'**
  String get pkmn_0161;

  /// No description provided for @pkmn_0162.
  ///
  /// In en, this message translates to:
  /// **'Furret'**
  String get pkmn_0162;

  /// No description provided for @pkmn_0163.
  ///
  /// In en, this message translates to:
  /// **'Hoothoot'**
  String get pkmn_0163;

  /// No description provided for @pkmn_0164.
  ///
  /// In en, this message translates to:
  /// **'Noctowl'**
  String get pkmn_0164;

  /// No description provided for @pkmn_0165.
  ///
  /// In en, this message translates to:
  /// **'Ledyba'**
  String get pkmn_0165;

  /// No description provided for @pkmn_0166.
  ///
  /// In en, this message translates to:
  /// **'Ledian'**
  String get pkmn_0166;

  /// No description provided for @pkmn_0167.
  ///
  /// In en, this message translates to:
  /// **'Spinarak'**
  String get pkmn_0167;

  /// No description provided for @pkmn_0168.
  ///
  /// In en, this message translates to:
  /// **'Ariados'**
  String get pkmn_0168;

  /// No description provided for @pkmn_0169.
  ///
  /// In en, this message translates to:
  /// **'Crobat'**
  String get pkmn_0169;

  /// No description provided for @pkmn_0170.
  ///
  /// In en, this message translates to:
  /// **'Chinchou'**
  String get pkmn_0170;

  /// No description provided for @pkmn_0171.
  ///
  /// In en, this message translates to:
  /// **'Lanturn'**
  String get pkmn_0171;

  /// No description provided for @pkmn_0172.
  ///
  /// In en, this message translates to:
  /// **'Pichu'**
  String get pkmn_0172;

  /// No description provided for @pkmn_0173.
  ///
  /// In en, this message translates to:
  /// **'Cleffa'**
  String get pkmn_0173;

  /// No description provided for @pkmn_0174.
  ///
  /// In en, this message translates to:
  /// **'Igglybuff'**
  String get pkmn_0174;

  /// No description provided for @pkmn_0175.
  ///
  /// In en, this message translates to:
  /// **'Togepi'**
  String get pkmn_0175;

  /// No description provided for @pkmn_0176.
  ///
  /// In en, this message translates to:
  /// **'Togetic'**
  String get pkmn_0176;

  /// No description provided for @pkmn_0177.
  ///
  /// In en, this message translates to:
  /// **'Natu'**
  String get pkmn_0177;

  /// No description provided for @pkmn_0178.
  ///
  /// In en, this message translates to:
  /// **'Xatu'**
  String get pkmn_0178;

  /// No description provided for @pkmn_0179.
  ///
  /// In en, this message translates to:
  /// **'Mareep'**
  String get pkmn_0179;

  /// No description provided for @pkmn_0180.
  ///
  /// In en, this message translates to:
  /// **'Flaaffy'**
  String get pkmn_0180;

  /// No description provided for @pkmn_0181.
  ///
  /// In en, this message translates to:
  /// **'Ampharos'**
  String get pkmn_0181;

  /// No description provided for @pkmn_0182.
  ///
  /// In en, this message translates to:
  /// **'Bellossom'**
  String get pkmn_0182;

  /// No description provided for @pkmn_0183.
  ///
  /// In en, this message translates to:
  /// **'Marill'**
  String get pkmn_0183;

  /// No description provided for @pkmn_0184.
  ///
  /// In en, this message translates to:
  /// **'Azumarill'**
  String get pkmn_0184;

  /// No description provided for @pkmn_0185.
  ///
  /// In en, this message translates to:
  /// **'Sudowoodo'**
  String get pkmn_0185;

  /// No description provided for @pkmn_0186.
  ///
  /// In en, this message translates to:
  /// **'Politoed'**
  String get pkmn_0186;

  /// No description provided for @pkmn_0187.
  ///
  /// In en, this message translates to:
  /// **'Hoppip'**
  String get pkmn_0187;

  /// No description provided for @pkmn_0188.
  ///
  /// In en, this message translates to:
  /// **'Skiploom'**
  String get pkmn_0188;

  /// No description provided for @pkmn_0189.
  ///
  /// In en, this message translates to:
  /// **'Jumpluff'**
  String get pkmn_0189;

  /// No description provided for @pkmn_0190.
  ///
  /// In en, this message translates to:
  /// **'Aipom'**
  String get pkmn_0190;

  /// No description provided for @pkmn_0191.
  ///
  /// In en, this message translates to:
  /// **'Sunkern'**
  String get pkmn_0191;

  /// No description provided for @pkmn_0192.
  ///
  /// In en, this message translates to:
  /// **'Sunflora'**
  String get pkmn_0192;

  /// No description provided for @pkmn_0193.
  ///
  /// In en, this message translates to:
  /// **'Yanma'**
  String get pkmn_0193;

  /// No description provided for @pkmn_0194.
  ///
  /// In en, this message translates to:
  /// **'Wooper'**
  String get pkmn_0194;

  /// No description provided for @pkmn_0195.
  ///
  /// In en, this message translates to:
  /// **'Quagsire'**
  String get pkmn_0195;

  /// No description provided for @pkmn_0196.
  ///
  /// In en, this message translates to:
  /// **'Espeon'**
  String get pkmn_0196;

  /// No description provided for @pkmn_0197.
  ///
  /// In en, this message translates to:
  /// **'Umbreon'**
  String get pkmn_0197;

  /// No description provided for @pkmn_0198.
  ///
  /// In en, this message translates to:
  /// **'Murkrow'**
  String get pkmn_0198;

  /// No description provided for @pkmn_0199.
  ///
  /// In en, this message translates to:
  /// **'Slowking'**
  String get pkmn_0199;

  /// No description provided for @pkmn_0200.
  ///
  /// In en, this message translates to:
  /// **'Misdreavus'**
  String get pkmn_0200;

  /// No description provided for @pkmn_0201.
  ///
  /// In en, this message translates to:
  /// **'Unown'**
  String get pkmn_0201;

  /// No description provided for @pkmn_0202.
  ///
  /// In en, this message translates to:
  /// **'Wobbuffet'**
  String get pkmn_0202;

  /// No description provided for @pkmn_0203.
  ///
  /// In en, this message translates to:
  /// **'Girafarig'**
  String get pkmn_0203;

  /// No description provided for @pkmn_0204.
  ///
  /// In en, this message translates to:
  /// **'Pineco'**
  String get pkmn_0204;

  /// No description provided for @pkmn_0205.
  ///
  /// In en, this message translates to:
  /// **'Forretress'**
  String get pkmn_0205;

  /// No description provided for @pkmn_0206.
  ///
  /// In en, this message translates to:
  /// **'Dunsparce'**
  String get pkmn_0206;

  /// No description provided for @pkmn_0207.
  ///
  /// In en, this message translates to:
  /// **'Gligar'**
  String get pkmn_0207;

  /// No description provided for @pkmn_0208.
  ///
  /// In en, this message translates to:
  /// **'Steelix'**
  String get pkmn_0208;

  /// No description provided for @pkmn_0209.
  ///
  /// In en, this message translates to:
  /// **'Snubbull'**
  String get pkmn_0209;

  /// No description provided for @pkmn_0210.
  ///
  /// In en, this message translates to:
  /// **'Granbull'**
  String get pkmn_0210;

  /// No description provided for @pkmn_0211.
  ///
  /// In en, this message translates to:
  /// **'Qwilfish'**
  String get pkmn_0211;

  /// No description provided for @pkmn_0212.
  ///
  /// In en, this message translates to:
  /// **'Scizor'**
  String get pkmn_0212;

  /// No description provided for @pkmn_0213.
  ///
  /// In en, this message translates to:
  /// **'Shuckle'**
  String get pkmn_0213;

  /// No description provided for @pkmn_0214.
  ///
  /// In en, this message translates to:
  /// **'Heracross'**
  String get pkmn_0214;

  /// No description provided for @pkmn_0215.
  ///
  /// In en, this message translates to:
  /// **'Sneasel'**
  String get pkmn_0215;

  /// No description provided for @pkmn_0216.
  ///
  /// In en, this message translates to:
  /// **'Teddiursa'**
  String get pkmn_0216;

  /// No description provided for @pkmn_0217.
  ///
  /// In en, this message translates to:
  /// **'Ursaring'**
  String get pkmn_0217;

  /// No description provided for @pkmn_0218.
  ///
  /// In en, this message translates to:
  /// **'Slugma'**
  String get pkmn_0218;

  /// No description provided for @pkmn_0219.
  ///
  /// In en, this message translates to:
  /// **'Magcargo'**
  String get pkmn_0219;

  /// No description provided for @pkmn_0220.
  ///
  /// In en, this message translates to:
  /// **'Swinub'**
  String get pkmn_0220;

  /// No description provided for @pkmn_0221.
  ///
  /// In en, this message translates to:
  /// **'Piloswine'**
  String get pkmn_0221;

  /// No description provided for @pkmn_0222.
  ///
  /// In en, this message translates to:
  /// **'Corsola'**
  String get pkmn_0222;

  /// No description provided for @pkmn_0223.
  ///
  /// In en, this message translates to:
  /// **'Remoraid'**
  String get pkmn_0223;

  /// No description provided for @pkmn_0224.
  ///
  /// In en, this message translates to:
  /// **'Octillery'**
  String get pkmn_0224;

  /// No description provided for @pkmn_0225.
  ///
  /// In en, this message translates to:
  /// **'Delibird'**
  String get pkmn_0225;

  /// No description provided for @pkmn_0226.
  ///
  /// In en, this message translates to:
  /// **'Mantine'**
  String get pkmn_0226;

  /// No description provided for @pkmn_0227.
  ///
  /// In en, this message translates to:
  /// **'Skarmory'**
  String get pkmn_0227;

  /// No description provided for @pkmn_0228.
  ///
  /// In en, this message translates to:
  /// **'Houndour'**
  String get pkmn_0228;

  /// No description provided for @pkmn_0229.
  ///
  /// In en, this message translates to:
  /// **'Houndoom'**
  String get pkmn_0229;

  /// No description provided for @pkmn_0230.
  ///
  /// In en, this message translates to:
  /// **'Kingdra'**
  String get pkmn_0230;

  /// No description provided for @pkmn_0231.
  ///
  /// In en, this message translates to:
  /// **'Phanpy'**
  String get pkmn_0231;

  /// No description provided for @pkmn_0232.
  ///
  /// In en, this message translates to:
  /// **'Donphan'**
  String get pkmn_0232;

  /// No description provided for @pkmn_0233.
  ///
  /// In en, this message translates to:
  /// **'Porygon2'**
  String get pkmn_0233;

  /// No description provided for @pkmn_0234.
  ///
  /// In en, this message translates to:
  /// **'Stantler'**
  String get pkmn_0234;

  /// No description provided for @pkmn_0235.
  ///
  /// In en, this message translates to:
  /// **'Smeargle'**
  String get pkmn_0235;

  /// No description provided for @pkmn_0236.
  ///
  /// In en, this message translates to:
  /// **'Tyrogue'**
  String get pkmn_0236;

  /// No description provided for @pkmn_0237.
  ///
  /// In en, this message translates to:
  /// **'Hitmontop'**
  String get pkmn_0237;

  /// No description provided for @pkmn_0238.
  ///
  /// In en, this message translates to:
  /// **'Smoochum'**
  String get pkmn_0238;

  /// No description provided for @pkmn_0239.
  ///
  /// In en, this message translates to:
  /// **'Elekid'**
  String get pkmn_0239;

  /// No description provided for @pkmn_0240.
  ///
  /// In en, this message translates to:
  /// **'Magby'**
  String get pkmn_0240;

  /// No description provided for @pkmn_0241.
  ///
  /// In en, this message translates to:
  /// **'Miltank'**
  String get pkmn_0241;

  /// No description provided for @pkmn_0242.
  ///
  /// In en, this message translates to:
  /// **'Blissey'**
  String get pkmn_0242;

  /// No description provided for @pkmn_0243.
  ///
  /// In en, this message translates to:
  /// **'Raikou'**
  String get pkmn_0243;

  /// No description provided for @pkmn_0244.
  ///
  /// In en, this message translates to:
  /// **'Entei'**
  String get pkmn_0244;

  /// No description provided for @pkmn_0245.
  ///
  /// In en, this message translates to:
  /// **'Suicune'**
  String get pkmn_0245;

  /// No description provided for @pkmn_0246.
  ///
  /// In en, this message translates to:
  /// **'Larvitar'**
  String get pkmn_0246;

  /// No description provided for @pkmn_0247.
  ///
  /// In en, this message translates to:
  /// **'Pupitar'**
  String get pkmn_0247;

  /// No description provided for @pkmn_0248.
  ///
  /// In en, this message translates to:
  /// **'Tyranitar'**
  String get pkmn_0248;

  /// No description provided for @pkmn_0249.
  ///
  /// In en, this message translates to:
  /// **'Lugia'**
  String get pkmn_0249;

  /// No description provided for @pkmn_0250.
  ///
  /// In en, this message translates to:
  /// **'Ho-Oh'**
  String get pkmn_0250;

  /// No description provided for @pkmn_0251.
  ///
  /// In en, this message translates to:
  /// **'Celebi'**
  String get pkmn_0251;

  /// No description provided for @pkmn_0252.
  ///
  /// In en, this message translates to:
  /// **'Treecko'**
  String get pkmn_0252;

  /// No description provided for @pkmn_0253.
  ///
  /// In en, this message translates to:
  /// **'Grovyle'**
  String get pkmn_0253;

  /// No description provided for @pkmn_0254.
  ///
  /// In en, this message translates to:
  /// **'Sceptile'**
  String get pkmn_0254;

  /// No description provided for @pkmn_0255.
  ///
  /// In en, this message translates to:
  /// **'Torchic'**
  String get pkmn_0255;

  /// No description provided for @pkmn_0256.
  ///
  /// In en, this message translates to:
  /// **'Combusken'**
  String get pkmn_0256;

  /// No description provided for @pkmn_0257.
  ///
  /// In en, this message translates to:
  /// **'Blaziken'**
  String get pkmn_0257;

  /// No description provided for @pkmn_0258.
  ///
  /// In en, this message translates to:
  /// **'Mudkip'**
  String get pkmn_0258;

  /// No description provided for @pkmn_0259.
  ///
  /// In en, this message translates to:
  /// **'Marshtomp'**
  String get pkmn_0259;

  /// No description provided for @pkmn_0260.
  ///
  /// In en, this message translates to:
  /// **'Swampert'**
  String get pkmn_0260;

  /// No description provided for @pkmn_0261.
  ///
  /// In en, this message translates to:
  /// **'Poochyena'**
  String get pkmn_0261;

  /// No description provided for @pkmn_0262.
  ///
  /// In en, this message translates to:
  /// **'Mightyena'**
  String get pkmn_0262;

  /// No description provided for @pkmn_0263.
  ///
  /// In en, this message translates to:
  /// **'Zigzagoon'**
  String get pkmn_0263;

  /// No description provided for @pkmn_0264.
  ///
  /// In en, this message translates to:
  /// **'Linoone'**
  String get pkmn_0264;

  /// No description provided for @pkmn_0265.
  ///
  /// In en, this message translates to:
  /// **'Wurmple'**
  String get pkmn_0265;

  /// No description provided for @pkmn_0266.
  ///
  /// In en, this message translates to:
  /// **'Silcoon'**
  String get pkmn_0266;

  /// No description provided for @pkmn_0267.
  ///
  /// In en, this message translates to:
  /// **'Beautifly'**
  String get pkmn_0267;

  /// No description provided for @pkmn_0268.
  ///
  /// In en, this message translates to:
  /// **'Cascoon'**
  String get pkmn_0268;

  /// No description provided for @pkmn_0269.
  ///
  /// In en, this message translates to:
  /// **'Dustox'**
  String get pkmn_0269;

  /// No description provided for @pkmn_0270.
  ///
  /// In en, this message translates to:
  /// **'Lotad'**
  String get pkmn_0270;

  /// No description provided for @pkmn_0271.
  ///
  /// In en, this message translates to:
  /// **'Lombre'**
  String get pkmn_0271;

  /// No description provided for @pkmn_0272.
  ///
  /// In en, this message translates to:
  /// **'Ludicolo'**
  String get pkmn_0272;

  /// No description provided for @pkmn_0273.
  ///
  /// In en, this message translates to:
  /// **'Seedot'**
  String get pkmn_0273;

  /// No description provided for @pkmn_0274.
  ///
  /// In en, this message translates to:
  /// **'Nuzleaf'**
  String get pkmn_0274;

  /// No description provided for @pkmn_0275.
  ///
  /// In en, this message translates to:
  /// **'Shiftry'**
  String get pkmn_0275;

  /// No description provided for @pkmn_0276.
  ///
  /// In en, this message translates to:
  /// **'Taillow'**
  String get pkmn_0276;

  /// No description provided for @pkmn_0277.
  ///
  /// In en, this message translates to:
  /// **'Swellow'**
  String get pkmn_0277;

  /// No description provided for @pkmn_0278.
  ///
  /// In en, this message translates to:
  /// **'Wingull'**
  String get pkmn_0278;

  /// No description provided for @pkmn_0279.
  ///
  /// In en, this message translates to:
  /// **'Pelipper'**
  String get pkmn_0279;

  /// No description provided for @pkmn_0280.
  ///
  /// In en, this message translates to:
  /// **'Ralts'**
  String get pkmn_0280;

  /// No description provided for @pkmn_0281.
  ///
  /// In en, this message translates to:
  /// **'Kirlia'**
  String get pkmn_0281;

  /// No description provided for @pkmn_0282.
  ///
  /// In en, this message translates to:
  /// **'Gardevoir'**
  String get pkmn_0282;

  /// No description provided for @pkmn_0283.
  ///
  /// In en, this message translates to:
  /// **'Surskit'**
  String get pkmn_0283;

  /// No description provided for @pkmn_0284.
  ///
  /// In en, this message translates to:
  /// **'Masquerain'**
  String get pkmn_0284;

  /// No description provided for @pkmn_0285.
  ///
  /// In en, this message translates to:
  /// **'Shroomish'**
  String get pkmn_0285;

  /// No description provided for @pkmn_0286.
  ///
  /// In en, this message translates to:
  /// **'Breloom'**
  String get pkmn_0286;

  /// No description provided for @pkmn_0287.
  ///
  /// In en, this message translates to:
  /// **'Slakoth'**
  String get pkmn_0287;

  /// No description provided for @pkmn_0288.
  ///
  /// In en, this message translates to:
  /// **'Vigoroth'**
  String get pkmn_0288;

  /// No description provided for @pkmn_0289.
  ///
  /// In en, this message translates to:
  /// **'Slaking'**
  String get pkmn_0289;

  /// No description provided for @pkmn_0290.
  ///
  /// In en, this message translates to:
  /// **'Nincada'**
  String get pkmn_0290;

  /// No description provided for @pkmn_0291.
  ///
  /// In en, this message translates to:
  /// **'Ninjask'**
  String get pkmn_0291;

  /// No description provided for @pkmn_0292.
  ///
  /// In en, this message translates to:
  /// **'Shedinja'**
  String get pkmn_0292;

  /// No description provided for @pkmn_0293.
  ///
  /// In en, this message translates to:
  /// **'Whismur'**
  String get pkmn_0293;

  /// No description provided for @pkmn_0294.
  ///
  /// In en, this message translates to:
  /// **'Loudred'**
  String get pkmn_0294;

  /// No description provided for @pkmn_0295.
  ///
  /// In en, this message translates to:
  /// **'Exploud'**
  String get pkmn_0295;

  /// No description provided for @pkmn_0296.
  ///
  /// In en, this message translates to:
  /// **'Makuhita'**
  String get pkmn_0296;

  /// No description provided for @pkmn_0297.
  ///
  /// In en, this message translates to:
  /// **'Hariyama'**
  String get pkmn_0297;

  /// No description provided for @pkmn_0298.
  ///
  /// In en, this message translates to:
  /// **'Azurill'**
  String get pkmn_0298;

  /// No description provided for @pkmn_0299.
  ///
  /// In en, this message translates to:
  /// **'Nosepass'**
  String get pkmn_0299;

  /// No description provided for @pkmn_0300.
  ///
  /// In en, this message translates to:
  /// **'Skitty'**
  String get pkmn_0300;

  /// No description provided for @pkmn_0301.
  ///
  /// In en, this message translates to:
  /// **'Delcatty'**
  String get pkmn_0301;

  /// No description provided for @pkmn_0302.
  ///
  /// In en, this message translates to:
  /// **'Sableye'**
  String get pkmn_0302;

  /// No description provided for @pkmn_0303.
  ///
  /// In en, this message translates to:
  /// **'Mawile'**
  String get pkmn_0303;

  /// No description provided for @pkmn_0304.
  ///
  /// In en, this message translates to:
  /// **'Aron'**
  String get pkmn_0304;

  /// No description provided for @pkmn_0305.
  ///
  /// In en, this message translates to:
  /// **'Lairon'**
  String get pkmn_0305;

  /// No description provided for @pkmn_0306.
  ///
  /// In en, this message translates to:
  /// **'Aggron'**
  String get pkmn_0306;

  /// No description provided for @pkmn_0307.
  ///
  /// In en, this message translates to:
  /// **'Meditite'**
  String get pkmn_0307;

  /// No description provided for @pkmn_0308.
  ///
  /// In en, this message translates to:
  /// **'Medicham'**
  String get pkmn_0308;

  /// No description provided for @pkmn_0309.
  ///
  /// In en, this message translates to:
  /// **'Electrike'**
  String get pkmn_0309;

  /// No description provided for @pkmn_0310.
  ///
  /// In en, this message translates to:
  /// **'Manectric'**
  String get pkmn_0310;

  /// No description provided for @pkmn_0311.
  ///
  /// In en, this message translates to:
  /// **'Plusle'**
  String get pkmn_0311;

  /// No description provided for @pkmn_0312.
  ///
  /// In en, this message translates to:
  /// **'Minun'**
  String get pkmn_0312;

  /// No description provided for @pkmn_0313.
  ///
  /// In en, this message translates to:
  /// **'Volbeat'**
  String get pkmn_0313;

  /// No description provided for @pkmn_0314.
  ///
  /// In en, this message translates to:
  /// **'Illumise'**
  String get pkmn_0314;

  /// No description provided for @pkmn_0315.
  ///
  /// In en, this message translates to:
  /// **'Roselia'**
  String get pkmn_0315;

  /// No description provided for @pkmn_0316.
  ///
  /// In en, this message translates to:
  /// **'Gulpin'**
  String get pkmn_0316;

  /// No description provided for @pkmn_0317.
  ///
  /// In en, this message translates to:
  /// **'Swalot'**
  String get pkmn_0317;

  /// No description provided for @pkmn_0318.
  ///
  /// In en, this message translates to:
  /// **'Carvanha'**
  String get pkmn_0318;

  /// No description provided for @pkmn_0319.
  ///
  /// In en, this message translates to:
  /// **'Sharpedo'**
  String get pkmn_0319;

  /// No description provided for @pkmn_0320.
  ///
  /// In en, this message translates to:
  /// **'Wailmer'**
  String get pkmn_0320;

  /// No description provided for @pkmn_0321.
  ///
  /// In en, this message translates to:
  /// **'Wailord'**
  String get pkmn_0321;

  /// No description provided for @pkmn_0322.
  ///
  /// In en, this message translates to:
  /// **'Numel'**
  String get pkmn_0322;

  /// No description provided for @pkmn_0323.
  ///
  /// In en, this message translates to:
  /// **'Camerupt'**
  String get pkmn_0323;

  /// No description provided for @pkmn_0324.
  ///
  /// In en, this message translates to:
  /// **'Torkoal'**
  String get pkmn_0324;

  /// No description provided for @pkmn_0325.
  ///
  /// In en, this message translates to:
  /// **'Spoink'**
  String get pkmn_0325;

  /// No description provided for @pkmn_0326.
  ///
  /// In en, this message translates to:
  /// **'Grumpig'**
  String get pkmn_0326;

  /// No description provided for @pkmn_0327.
  ///
  /// In en, this message translates to:
  /// **'Spinda'**
  String get pkmn_0327;

  /// No description provided for @pkmn_0328.
  ///
  /// In en, this message translates to:
  /// **'Trapinch'**
  String get pkmn_0328;

  /// No description provided for @pkmn_0329.
  ///
  /// In en, this message translates to:
  /// **'Vibrava'**
  String get pkmn_0329;

  /// No description provided for @pkmn_0330.
  ///
  /// In en, this message translates to:
  /// **'Flygon'**
  String get pkmn_0330;

  /// No description provided for @pkmn_0331.
  ///
  /// In en, this message translates to:
  /// **'Cacnea'**
  String get pkmn_0331;

  /// No description provided for @pkmn_0332.
  ///
  /// In en, this message translates to:
  /// **'Cacturne'**
  String get pkmn_0332;

  /// No description provided for @pkmn_0333.
  ///
  /// In en, this message translates to:
  /// **'Swablu'**
  String get pkmn_0333;

  /// No description provided for @pkmn_0334.
  ///
  /// In en, this message translates to:
  /// **'Altaria'**
  String get pkmn_0334;

  /// No description provided for @pkmn_0335.
  ///
  /// In en, this message translates to:
  /// **'Zangoose'**
  String get pkmn_0335;

  /// No description provided for @pkmn_0336.
  ///
  /// In en, this message translates to:
  /// **'Seviper'**
  String get pkmn_0336;

  /// No description provided for @pkmn_0337.
  ///
  /// In en, this message translates to:
  /// **'Lunatone'**
  String get pkmn_0337;

  /// No description provided for @pkmn_0338.
  ///
  /// In en, this message translates to:
  /// **'Solrock'**
  String get pkmn_0338;

  /// No description provided for @pkmn_0339.
  ///
  /// In en, this message translates to:
  /// **'Barboach'**
  String get pkmn_0339;

  /// No description provided for @pkmn_0340.
  ///
  /// In en, this message translates to:
  /// **'Whiscash'**
  String get pkmn_0340;

  /// No description provided for @pkmn_0341.
  ///
  /// In en, this message translates to:
  /// **'Corphish'**
  String get pkmn_0341;

  /// No description provided for @pkmn_0342.
  ///
  /// In en, this message translates to:
  /// **'Crawdaunt'**
  String get pkmn_0342;

  /// No description provided for @pkmn_0343.
  ///
  /// In en, this message translates to:
  /// **'Baltoy'**
  String get pkmn_0343;

  /// No description provided for @pkmn_0344.
  ///
  /// In en, this message translates to:
  /// **'Claydol'**
  String get pkmn_0344;

  /// No description provided for @pkmn_0345.
  ///
  /// In en, this message translates to:
  /// **'Lileep'**
  String get pkmn_0345;

  /// No description provided for @pkmn_0346.
  ///
  /// In en, this message translates to:
  /// **'Cradily'**
  String get pkmn_0346;

  /// No description provided for @pkmn_0347.
  ///
  /// In en, this message translates to:
  /// **'Anorith'**
  String get pkmn_0347;

  /// No description provided for @pkmn_0348.
  ///
  /// In en, this message translates to:
  /// **'Armaldo'**
  String get pkmn_0348;

  /// No description provided for @pkmn_0349.
  ///
  /// In en, this message translates to:
  /// **'Feebas'**
  String get pkmn_0349;

  /// No description provided for @pkmn_0350.
  ///
  /// In en, this message translates to:
  /// **'Milotic'**
  String get pkmn_0350;

  /// No description provided for @pkmn_0351.
  ///
  /// In en, this message translates to:
  /// **'Castform'**
  String get pkmn_0351;

  /// No description provided for @pkmn_0352.
  ///
  /// In en, this message translates to:
  /// **'Kecleon'**
  String get pkmn_0352;

  /// No description provided for @pkmn_0353.
  ///
  /// In en, this message translates to:
  /// **'Shuppet'**
  String get pkmn_0353;

  /// No description provided for @pkmn_0354.
  ///
  /// In en, this message translates to:
  /// **'Banette'**
  String get pkmn_0354;

  /// No description provided for @pkmn_0355.
  ///
  /// In en, this message translates to:
  /// **'Duskull'**
  String get pkmn_0355;

  /// No description provided for @pkmn_0356.
  ///
  /// In en, this message translates to:
  /// **'Dusclops'**
  String get pkmn_0356;

  /// No description provided for @pkmn_0357.
  ///
  /// In en, this message translates to:
  /// **'Tropius'**
  String get pkmn_0357;

  /// No description provided for @pkmn_0358.
  ///
  /// In en, this message translates to:
  /// **'Chimecho'**
  String get pkmn_0358;

  /// No description provided for @pkmn_0359.
  ///
  /// In en, this message translates to:
  /// **'Absol'**
  String get pkmn_0359;

  /// No description provided for @pkmn_0360.
  ///
  /// In en, this message translates to:
  /// **'Wynaut'**
  String get pkmn_0360;

  /// No description provided for @pkmn_0361.
  ///
  /// In en, this message translates to:
  /// **'Snorunt'**
  String get pkmn_0361;

  /// No description provided for @pkmn_0362.
  ///
  /// In en, this message translates to:
  /// **'Glalie'**
  String get pkmn_0362;

  /// No description provided for @pkmn_0363.
  ///
  /// In en, this message translates to:
  /// **'Spheal'**
  String get pkmn_0363;

  /// No description provided for @pkmn_0364.
  ///
  /// In en, this message translates to:
  /// **'Sealeo'**
  String get pkmn_0364;

  /// No description provided for @pkmn_0365.
  ///
  /// In en, this message translates to:
  /// **'Walrein'**
  String get pkmn_0365;

  /// No description provided for @pkmn_0366.
  ///
  /// In en, this message translates to:
  /// **'Clamperl'**
  String get pkmn_0366;

  /// No description provided for @pkmn_0367.
  ///
  /// In en, this message translates to:
  /// **'Huntail'**
  String get pkmn_0367;

  /// No description provided for @pkmn_0368.
  ///
  /// In en, this message translates to:
  /// **'Gorebyss'**
  String get pkmn_0368;

  /// No description provided for @pkmn_0369.
  ///
  /// In en, this message translates to:
  /// **'Relicanth'**
  String get pkmn_0369;

  /// No description provided for @pkmn_0370.
  ///
  /// In en, this message translates to:
  /// **'Luvdisc'**
  String get pkmn_0370;

  /// No description provided for @pkmn_0371.
  ///
  /// In en, this message translates to:
  /// **'Bagon'**
  String get pkmn_0371;

  /// No description provided for @pkmn_0372.
  ///
  /// In en, this message translates to:
  /// **'Shelgon'**
  String get pkmn_0372;

  /// No description provided for @pkmn_0373.
  ///
  /// In en, this message translates to:
  /// **'Salamence'**
  String get pkmn_0373;

  /// No description provided for @pkmn_0374.
  ///
  /// In en, this message translates to:
  /// **'Beldum'**
  String get pkmn_0374;

  /// No description provided for @pkmn_0375.
  ///
  /// In en, this message translates to:
  /// **'Metang'**
  String get pkmn_0375;

  /// No description provided for @pkmn_0376.
  ///
  /// In en, this message translates to:
  /// **'Metagross'**
  String get pkmn_0376;

  /// No description provided for @pkmn_0377.
  ///
  /// In en, this message translates to:
  /// **'Regirock'**
  String get pkmn_0377;

  /// No description provided for @pkmn_0378.
  ///
  /// In en, this message translates to:
  /// **'Regice'**
  String get pkmn_0378;

  /// No description provided for @pkmn_0379.
  ///
  /// In en, this message translates to:
  /// **'Registeel'**
  String get pkmn_0379;

  /// No description provided for @pkmn_0380.
  ///
  /// In en, this message translates to:
  /// **'Latias'**
  String get pkmn_0380;

  /// No description provided for @pkmn_0381.
  ///
  /// In en, this message translates to:
  /// **'Latios'**
  String get pkmn_0381;

  /// No description provided for @pkmn_0382.
  ///
  /// In en, this message translates to:
  /// **'Kyogre'**
  String get pkmn_0382;

  /// No description provided for @pkmn_0383.
  ///
  /// In en, this message translates to:
  /// **'Groudon'**
  String get pkmn_0383;

  /// No description provided for @pkmn_0384.
  ///
  /// In en, this message translates to:
  /// **'Rayquaza'**
  String get pkmn_0384;

  /// No description provided for @pkmn_0385.
  ///
  /// In en, this message translates to:
  /// **'Jirachi'**
  String get pkmn_0385;

  /// No description provided for @pkmn_0386.
  ///
  /// In en, this message translates to:
  /// **'Deoxys'**
  String get pkmn_0386;

  /// No description provided for @pkmn_0387.
  ///
  /// In en, this message translates to:
  /// **'Turtwig'**
  String get pkmn_0387;

  /// No description provided for @pkmn_0388.
  ///
  /// In en, this message translates to:
  /// **'Grotle'**
  String get pkmn_0388;

  /// No description provided for @pkmn_0389.
  ///
  /// In en, this message translates to:
  /// **'Torterra'**
  String get pkmn_0389;

  /// No description provided for @pkmn_0390.
  ///
  /// In en, this message translates to:
  /// **'Chimchar'**
  String get pkmn_0390;

  /// No description provided for @pkmn_0391.
  ///
  /// In en, this message translates to:
  /// **'Monferno'**
  String get pkmn_0391;

  /// No description provided for @pkmn_0392.
  ///
  /// In en, this message translates to:
  /// **'Infernape'**
  String get pkmn_0392;

  /// No description provided for @pkmn_0393.
  ///
  /// In en, this message translates to:
  /// **'Piplup'**
  String get pkmn_0393;

  /// No description provided for @pkmn_0394.
  ///
  /// In en, this message translates to:
  /// **'Prinplup'**
  String get pkmn_0394;

  /// No description provided for @pkmn_0395.
  ///
  /// In en, this message translates to:
  /// **'Empoleon'**
  String get pkmn_0395;

  /// No description provided for @pkmn_0396.
  ///
  /// In en, this message translates to:
  /// **'Starly'**
  String get pkmn_0396;

  /// No description provided for @pkmn_0397.
  ///
  /// In en, this message translates to:
  /// **'Staravia'**
  String get pkmn_0397;

  /// No description provided for @pkmn_0398.
  ///
  /// In en, this message translates to:
  /// **'Staraptor'**
  String get pkmn_0398;

  /// No description provided for @pkmn_0399.
  ///
  /// In en, this message translates to:
  /// **'Bidoof'**
  String get pkmn_0399;

  /// No description provided for @pkmn_0400.
  ///
  /// In en, this message translates to:
  /// **'Bibarel'**
  String get pkmn_0400;

  /// No description provided for @pkmn_0401.
  ///
  /// In en, this message translates to:
  /// **'Kricketot'**
  String get pkmn_0401;

  /// No description provided for @pkmn_0402.
  ///
  /// In en, this message translates to:
  /// **'Kricketune'**
  String get pkmn_0402;

  /// No description provided for @pkmn_0403.
  ///
  /// In en, this message translates to:
  /// **'Shinx'**
  String get pkmn_0403;

  /// No description provided for @pkmn_0404.
  ///
  /// In en, this message translates to:
  /// **'Luxio'**
  String get pkmn_0404;

  /// No description provided for @pkmn_0405.
  ///
  /// In en, this message translates to:
  /// **'Luxray'**
  String get pkmn_0405;

  /// No description provided for @pkmn_0406.
  ///
  /// In en, this message translates to:
  /// **'Budew'**
  String get pkmn_0406;

  /// No description provided for @pkmn_0407.
  ///
  /// In en, this message translates to:
  /// **'Roserade'**
  String get pkmn_0407;

  /// No description provided for @pkmn_0408.
  ///
  /// In en, this message translates to:
  /// **'Cranidos'**
  String get pkmn_0408;

  /// No description provided for @pkmn_0409.
  ///
  /// In en, this message translates to:
  /// **'Rampardos'**
  String get pkmn_0409;

  /// No description provided for @pkmn_0410.
  ///
  /// In en, this message translates to:
  /// **'Shieldon'**
  String get pkmn_0410;

  /// No description provided for @pkmn_0411.
  ///
  /// In en, this message translates to:
  /// **'Bastiodon'**
  String get pkmn_0411;

  /// No description provided for @pkmn_0412.
  ///
  /// In en, this message translates to:
  /// **'Burmy'**
  String get pkmn_0412;

  /// No description provided for @pkmn_0413.
  ///
  /// In en, this message translates to:
  /// **'Wormadam'**
  String get pkmn_0413;

  /// No description provided for @pkmn_0414.
  ///
  /// In en, this message translates to:
  /// **'Mothim'**
  String get pkmn_0414;

  /// No description provided for @pkmn_0415.
  ///
  /// In en, this message translates to:
  /// **'Combee'**
  String get pkmn_0415;

  /// No description provided for @pkmn_0416.
  ///
  /// In en, this message translates to:
  /// **'Vespiquen'**
  String get pkmn_0416;

  /// No description provided for @pkmn_0417.
  ///
  /// In en, this message translates to:
  /// **'Pachirisu'**
  String get pkmn_0417;

  /// No description provided for @pkmn_0418.
  ///
  /// In en, this message translates to:
  /// **'Buizel'**
  String get pkmn_0418;

  /// No description provided for @pkmn_0419.
  ///
  /// In en, this message translates to:
  /// **'Floatzel'**
  String get pkmn_0419;

  /// No description provided for @pkmn_0420.
  ///
  /// In en, this message translates to:
  /// **'Cherubi'**
  String get pkmn_0420;

  /// No description provided for @pkmn_0421.
  ///
  /// In en, this message translates to:
  /// **'Cherrim'**
  String get pkmn_0421;

  /// No description provided for @pkmn_0422.
  ///
  /// In en, this message translates to:
  /// **'Shellos'**
  String get pkmn_0422;

  /// No description provided for @pkmn_0423.
  ///
  /// In en, this message translates to:
  /// **'Gastrodon'**
  String get pkmn_0423;

  /// No description provided for @pkmn_0424.
  ///
  /// In en, this message translates to:
  /// **'Ambipom'**
  String get pkmn_0424;

  /// No description provided for @pkmn_0425.
  ///
  /// In en, this message translates to:
  /// **'Drifloon'**
  String get pkmn_0425;

  /// No description provided for @pkmn_0426.
  ///
  /// In en, this message translates to:
  /// **'Drifblim'**
  String get pkmn_0426;

  /// No description provided for @pkmn_0427.
  ///
  /// In en, this message translates to:
  /// **'Buneary'**
  String get pkmn_0427;

  /// No description provided for @pkmn_0428.
  ///
  /// In en, this message translates to:
  /// **'Lopunny'**
  String get pkmn_0428;

  /// No description provided for @pkmn_0429.
  ///
  /// In en, this message translates to:
  /// **'Mismagius'**
  String get pkmn_0429;

  /// No description provided for @pkmn_0430.
  ///
  /// In en, this message translates to:
  /// **'Honchkrow'**
  String get pkmn_0430;

  /// No description provided for @pkmn_0431.
  ///
  /// In en, this message translates to:
  /// **'Glameow'**
  String get pkmn_0431;

  /// No description provided for @pkmn_0432.
  ///
  /// In en, this message translates to:
  /// **'Purugly'**
  String get pkmn_0432;

  /// No description provided for @pkmn_0433.
  ///
  /// In en, this message translates to:
  /// **'Chingling'**
  String get pkmn_0433;

  /// No description provided for @pkmn_0434.
  ///
  /// In en, this message translates to:
  /// **'Stunky'**
  String get pkmn_0434;

  /// No description provided for @pkmn_0435.
  ///
  /// In en, this message translates to:
  /// **'Skuntank'**
  String get pkmn_0435;

  /// No description provided for @pkmn_0436.
  ///
  /// In en, this message translates to:
  /// **'Bronzor'**
  String get pkmn_0436;

  /// No description provided for @pkmn_0437.
  ///
  /// In en, this message translates to:
  /// **'Bronzong'**
  String get pkmn_0437;

  /// No description provided for @pkmn_0438.
  ///
  /// In en, this message translates to:
  /// **'Bonsly'**
  String get pkmn_0438;

  /// No description provided for @pkmn_0439.
  ///
  /// In en, this message translates to:
  /// **'Mime Jr.'**
  String get pkmn_0439;

  /// No description provided for @pkmn_0440.
  ///
  /// In en, this message translates to:
  /// **'Happiny'**
  String get pkmn_0440;

  /// No description provided for @pkmn_0441.
  ///
  /// In en, this message translates to:
  /// **'Chatot'**
  String get pkmn_0441;

  /// No description provided for @pkmn_0442.
  ///
  /// In en, this message translates to:
  /// **'Spiritomb'**
  String get pkmn_0442;

  /// No description provided for @pkmn_0443.
  ///
  /// In en, this message translates to:
  /// **'Gible'**
  String get pkmn_0443;

  /// No description provided for @pkmn_0444.
  ///
  /// In en, this message translates to:
  /// **'Gabite'**
  String get pkmn_0444;

  /// No description provided for @pkmn_0445.
  ///
  /// In en, this message translates to:
  /// **'Garchomp'**
  String get pkmn_0445;

  /// No description provided for @pkmn_0446.
  ///
  /// In en, this message translates to:
  /// **'Munchlax'**
  String get pkmn_0446;

  /// No description provided for @pkmn_0447.
  ///
  /// In en, this message translates to:
  /// **'Riolu'**
  String get pkmn_0447;

  /// No description provided for @pkmn_0448.
  ///
  /// In en, this message translates to:
  /// **'Lucario'**
  String get pkmn_0448;

  /// No description provided for @pkmn_0449.
  ///
  /// In en, this message translates to:
  /// **'Hippopotas'**
  String get pkmn_0449;

  /// No description provided for @pkmn_0450.
  ///
  /// In en, this message translates to:
  /// **'Hippowdon'**
  String get pkmn_0450;

  /// No description provided for @pkmn_0451.
  ///
  /// In en, this message translates to:
  /// **'Skorupi'**
  String get pkmn_0451;

  /// No description provided for @pkmn_0452.
  ///
  /// In en, this message translates to:
  /// **'Drapion'**
  String get pkmn_0452;

  /// No description provided for @pkmn_0453.
  ///
  /// In en, this message translates to:
  /// **'Croagunk'**
  String get pkmn_0453;

  /// No description provided for @pkmn_0454.
  ///
  /// In en, this message translates to:
  /// **'Toxicroak'**
  String get pkmn_0454;

  /// No description provided for @pkmn_0455.
  ///
  /// In en, this message translates to:
  /// **'Carnivine'**
  String get pkmn_0455;

  /// No description provided for @pkmn_0456.
  ///
  /// In en, this message translates to:
  /// **'Finneon'**
  String get pkmn_0456;

  /// No description provided for @pkmn_0457.
  ///
  /// In en, this message translates to:
  /// **'Lumineon'**
  String get pkmn_0457;

  /// No description provided for @pkmn_0458.
  ///
  /// In en, this message translates to:
  /// **'Mantyke'**
  String get pkmn_0458;

  /// No description provided for @pkmn_0459.
  ///
  /// In en, this message translates to:
  /// **'Snover'**
  String get pkmn_0459;

  /// No description provided for @pkmn_0460.
  ///
  /// In en, this message translates to:
  /// **'Abomasnow'**
  String get pkmn_0460;

  /// No description provided for @pkmn_0461.
  ///
  /// In en, this message translates to:
  /// **'Weavile'**
  String get pkmn_0461;

  /// No description provided for @pkmn_0462.
  ///
  /// In en, this message translates to:
  /// **'Magnezone'**
  String get pkmn_0462;

  /// No description provided for @pkmn_0463.
  ///
  /// In en, this message translates to:
  /// **'Lickilicky'**
  String get pkmn_0463;

  /// No description provided for @pkmn_0464.
  ///
  /// In en, this message translates to:
  /// **'Rhyperior'**
  String get pkmn_0464;

  /// No description provided for @pkmn_0465.
  ///
  /// In en, this message translates to:
  /// **'Tangrowth'**
  String get pkmn_0465;

  /// No description provided for @pkmn_0466.
  ///
  /// In en, this message translates to:
  /// **'Electivire'**
  String get pkmn_0466;

  /// No description provided for @pkmn_0467.
  ///
  /// In en, this message translates to:
  /// **'Magmortar'**
  String get pkmn_0467;

  /// No description provided for @pkmn_0468.
  ///
  /// In en, this message translates to:
  /// **'Togekiss'**
  String get pkmn_0468;

  /// No description provided for @pkmn_0469.
  ///
  /// In en, this message translates to:
  /// **'Yanmega'**
  String get pkmn_0469;

  /// No description provided for @pkmn_0470.
  ///
  /// In en, this message translates to:
  /// **'Leafeon'**
  String get pkmn_0470;

  /// No description provided for @pkmn_0471.
  ///
  /// In en, this message translates to:
  /// **'Glaceon'**
  String get pkmn_0471;

  /// No description provided for @pkmn_0472.
  ///
  /// In en, this message translates to:
  /// **'Gliscor'**
  String get pkmn_0472;

  /// No description provided for @pkmn_0473.
  ///
  /// In en, this message translates to:
  /// **'Mamoswine'**
  String get pkmn_0473;

  /// No description provided for @pkmn_0474.
  ///
  /// In en, this message translates to:
  /// **'Porygon-Z'**
  String get pkmn_0474;

  /// No description provided for @pkmn_0475.
  ///
  /// In en, this message translates to:
  /// **'Gallade'**
  String get pkmn_0475;

  /// No description provided for @pkmn_0476.
  ///
  /// In en, this message translates to:
  /// **'Probopass'**
  String get pkmn_0476;

  /// No description provided for @pkmn_0477.
  ///
  /// In en, this message translates to:
  /// **'Dusknoir'**
  String get pkmn_0477;

  /// No description provided for @pkmn_0478.
  ///
  /// In en, this message translates to:
  /// **'Froslass'**
  String get pkmn_0478;

  /// No description provided for @pkmn_0479.
  ///
  /// In en, this message translates to:
  /// **'Rotom'**
  String get pkmn_0479;

  /// No description provided for @pkmn_0480.
  ///
  /// In en, this message translates to:
  /// **'Uxie'**
  String get pkmn_0480;

  /// No description provided for @pkmn_0481.
  ///
  /// In en, this message translates to:
  /// **'Mesprit'**
  String get pkmn_0481;

  /// No description provided for @pkmn_0482.
  ///
  /// In en, this message translates to:
  /// **'Azelf'**
  String get pkmn_0482;

  /// No description provided for @pkmn_0483.
  ///
  /// In en, this message translates to:
  /// **'Dialga'**
  String get pkmn_0483;

  /// No description provided for @pkmn_0484.
  ///
  /// In en, this message translates to:
  /// **'Palkia'**
  String get pkmn_0484;

  /// No description provided for @pkmn_0485.
  ///
  /// In en, this message translates to:
  /// **'Heatran'**
  String get pkmn_0485;

  /// No description provided for @pkmn_0486.
  ///
  /// In en, this message translates to:
  /// **'Regigigas'**
  String get pkmn_0486;

  /// No description provided for @pkmn_0487.
  ///
  /// In en, this message translates to:
  /// **'Giratina'**
  String get pkmn_0487;

  /// No description provided for @pkmn_0488.
  ///
  /// In en, this message translates to:
  /// **'Cresselia'**
  String get pkmn_0488;

  /// No description provided for @pkmn_0489.
  ///
  /// In en, this message translates to:
  /// **'Phione'**
  String get pkmn_0489;

  /// No description provided for @pkmn_0490.
  ///
  /// In en, this message translates to:
  /// **'Manaphy'**
  String get pkmn_0490;

  /// No description provided for @pkmn_0491.
  ///
  /// In en, this message translates to:
  /// **'Darkrai'**
  String get pkmn_0491;

  /// No description provided for @pkmn_0492.
  ///
  /// In en, this message translates to:
  /// **'Shaymin'**
  String get pkmn_0492;

  /// No description provided for @pkmn_0493.
  ///
  /// In en, this message translates to:
  /// **'Arceus'**
  String get pkmn_0493;

  /// No description provided for @pkmn_0494.
  ///
  /// In en, this message translates to:
  /// **'Victini'**
  String get pkmn_0494;

  /// No description provided for @pkmn_0495.
  ///
  /// In en, this message translates to:
  /// **'Snivy'**
  String get pkmn_0495;

  /// No description provided for @pkmn_0496.
  ///
  /// In en, this message translates to:
  /// **'Servine'**
  String get pkmn_0496;

  /// No description provided for @pkmn_0497.
  ///
  /// In en, this message translates to:
  /// **'Serperior'**
  String get pkmn_0497;

  /// No description provided for @pkmn_0498.
  ///
  /// In en, this message translates to:
  /// **'Tepig'**
  String get pkmn_0498;

  /// No description provided for @pkmn_0499.
  ///
  /// In en, this message translates to:
  /// **'Pignite'**
  String get pkmn_0499;

  /// No description provided for @pkmn_0500.
  ///
  /// In en, this message translates to:
  /// **'Emboar'**
  String get pkmn_0500;

  /// No description provided for @pkmn_0501.
  ///
  /// In en, this message translates to:
  /// **'Oshawott'**
  String get pkmn_0501;

  /// No description provided for @pkmn_0502.
  ///
  /// In en, this message translates to:
  /// **'Dewott'**
  String get pkmn_0502;

  /// No description provided for @pkmn_0503.
  ///
  /// In en, this message translates to:
  /// **'Samurott'**
  String get pkmn_0503;

  /// No description provided for @pkmn_0504.
  ///
  /// In en, this message translates to:
  /// **'Patrat'**
  String get pkmn_0504;

  /// No description provided for @pkmn_0505.
  ///
  /// In en, this message translates to:
  /// **'Watchog'**
  String get pkmn_0505;

  /// No description provided for @pkmn_0506.
  ///
  /// In en, this message translates to:
  /// **'Lillipup'**
  String get pkmn_0506;

  /// No description provided for @pkmn_0507.
  ///
  /// In en, this message translates to:
  /// **'Herdier'**
  String get pkmn_0507;

  /// No description provided for @pkmn_0508.
  ///
  /// In en, this message translates to:
  /// **'Stoutland'**
  String get pkmn_0508;

  /// No description provided for @pkmn_0509.
  ///
  /// In en, this message translates to:
  /// **'Purrloin'**
  String get pkmn_0509;

  /// No description provided for @pkmn_0510.
  ///
  /// In en, this message translates to:
  /// **'Liepard'**
  String get pkmn_0510;

  /// No description provided for @pkmn_0511.
  ///
  /// In en, this message translates to:
  /// **'Pansage'**
  String get pkmn_0511;

  /// No description provided for @pkmn_0512.
  ///
  /// In en, this message translates to:
  /// **'Simisage'**
  String get pkmn_0512;

  /// No description provided for @pkmn_0513.
  ///
  /// In en, this message translates to:
  /// **'Pansear'**
  String get pkmn_0513;

  /// No description provided for @pkmn_0514.
  ///
  /// In en, this message translates to:
  /// **'Simisear'**
  String get pkmn_0514;

  /// No description provided for @pkmn_0515.
  ///
  /// In en, this message translates to:
  /// **'Panpour'**
  String get pkmn_0515;

  /// No description provided for @pkmn_0516.
  ///
  /// In en, this message translates to:
  /// **'Simipour'**
  String get pkmn_0516;

  /// No description provided for @pkmn_0517.
  ///
  /// In en, this message translates to:
  /// **'Munna'**
  String get pkmn_0517;

  /// No description provided for @pkmn_0518.
  ///
  /// In en, this message translates to:
  /// **'Musharna'**
  String get pkmn_0518;

  /// No description provided for @pkmn_0519.
  ///
  /// In en, this message translates to:
  /// **'Pidove'**
  String get pkmn_0519;

  /// No description provided for @pkmn_0520.
  ///
  /// In en, this message translates to:
  /// **'Tranquill'**
  String get pkmn_0520;

  /// No description provided for @pkmn_0521.
  ///
  /// In en, this message translates to:
  /// **'Unfezant'**
  String get pkmn_0521;

  /// No description provided for @pkmn_0522.
  ///
  /// In en, this message translates to:
  /// **'Blitzle'**
  String get pkmn_0522;

  /// No description provided for @pkmn_0523.
  ///
  /// In en, this message translates to:
  /// **'Zebstrika'**
  String get pkmn_0523;

  /// No description provided for @pkmn_0524.
  ///
  /// In en, this message translates to:
  /// **'Roggenrola'**
  String get pkmn_0524;

  /// No description provided for @pkmn_0525.
  ///
  /// In en, this message translates to:
  /// **'Boldore'**
  String get pkmn_0525;

  /// No description provided for @pkmn_0526.
  ///
  /// In en, this message translates to:
  /// **'Gigalith'**
  String get pkmn_0526;

  /// No description provided for @pkmn_0527.
  ///
  /// In en, this message translates to:
  /// **'Woobat'**
  String get pkmn_0527;

  /// No description provided for @pkmn_0528.
  ///
  /// In en, this message translates to:
  /// **'Swoobat'**
  String get pkmn_0528;

  /// No description provided for @pkmn_0529.
  ///
  /// In en, this message translates to:
  /// **'Drilbur'**
  String get pkmn_0529;

  /// No description provided for @pkmn_0530.
  ///
  /// In en, this message translates to:
  /// **'Excadrill'**
  String get pkmn_0530;

  /// No description provided for @pkmn_0531.
  ///
  /// In en, this message translates to:
  /// **'Audino'**
  String get pkmn_0531;

  /// No description provided for @pkmn_0532.
  ///
  /// In en, this message translates to:
  /// **'Timburr'**
  String get pkmn_0532;

  /// No description provided for @pkmn_0533.
  ///
  /// In en, this message translates to:
  /// **'Gurdurr'**
  String get pkmn_0533;

  /// No description provided for @pkmn_0534.
  ///
  /// In en, this message translates to:
  /// **'Conkeldurr'**
  String get pkmn_0534;

  /// No description provided for @pkmn_0535.
  ///
  /// In en, this message translates to:
  /// **'Tympole'**
  String get pkmn_0535;

  /// No description provided for @pkmn_0536.
  ///
  /// In en, this message translates to:
  /// **'Palpitoad'**
  String get pkmn_0536;

  /// No description provided for @pkmn_0537.
  ///
  /// In en, this message translates to:
  /// **'Seismitoad'**
  String get pkmn_0537;

  /// No description provided for @pkmn_0538.
  ///
  /// In en, this message translates to:
  /// **'Throh'**
  String get pkmn_0538;

  /// No description provided for @pkmn_0539.
  ///
  /// In en, this message translates to:
  /// **'Sawk'**
  String get pkmn_0539;

  /// No description provided for @pkmn_0540.
  ///
  /// In en, this message translates to:
  /// **'Sewaddle'**
  String get pkmn_0540;

  /// No description provided for @pkmn_0541.
  ///
  /// In en, this message translates to:
  /// **'Swadloon'**
  String get pkmn_0541;

  /// No description provided for @pkmn_0542.
  ///
  /// In en, this message translates to:
  /// **'Leavanny'**
  String get pkmn_0542;

  /// No description provided for @pkmn_0543.
  ///
  /// In en, this message translates to:
  /// **'Venipede'**
  String get pkmn_0543;

  /// No description provided for @pkmn_0544.
  ///
  /// In en, this message translates to:
  /// **'Whirlipede'**
  String get pkmn_0544;

  /// No description provided for @pkmn_0545.
  ///
  /// In en, this message translates to:
  /// **'Scolipede'**
  String get pkmn_0545;

  /// No description provided for @pkmn_0546.
  ///
  /// In en, this message translates to:
  /// **'Cottonee'**
  String get pkmn_0546;

  /// No description provided for @pkmn_0547.
  ///
  /// In en, this message translates to:
  /// **'Whimsicott'**
  String get pkmn_0547;

  /// No description provided for @pkmn_0548.
  ///
  /// In en, this message translates to:
  /// **'Petilil'**
  String get pkmn_0548;

  /// No description provided for @pkmn_0549.
  ///
  /// In en, this message translates to:
  /// **'Lilligant'**
  String get pkmn_0549;

  /// No description provided for @pkmn_0550.
  ///
  /// In en, this message translates to:
  /// **'Basculin'**
  String get pkmn_0550;

  /// No description provided for @pkmn_0551.
  ///
  /// In en, this message translates to:
  /// **'Sandile'**
  String get pkmn_0551;

  /// No description provided for @pkmn_0552.
  ///
  /// In en, this message translates to:
  /// **'Krokorok'**
  String get pkmn_0552;

  /// No description provided for @pkmn_0553.
  ///
  /// In en, this message translates to:
  /// **'Krookodile'**
  String get pkmn_0553;

  /// No description provided for @pkmn_0554.
  ///
  /// In en, this message translates to:
  /// **'Darumaka'**
  String get pkmn_0554;

  /// No description provided for @pkmn_0555.
  ///
  /// In en, this message translates to:
  /// **'Darmanitan'**
  String get pkmn_0555;

  /// No description provided for @pkmn_0556.
  ///
  /// In en, this message translates to:
  /// **'Maractus'**
  String get pkmn_0556;

  /// No description provided for @pkmn_0557.
  ///
  /// In en, this message translates to:
  /// **'Dwebble'**
  String get pkmn_0557;

  /// No description provided for @pkmn_0558.
  ///
  /// In en, this message translates to:
  /// **'Crustle'**
  String get pkmn_0558;

  /// No description provided for @pkmn_0559.
  ///
  /// In en, this message translates to:
  /// **'Scraggy'**
  String get pkmn_0559;

  /// No description provided for @pkmn_0560.
  ///
  /// In en, this message translates to:
  /// **'Scrafty'**
  String get pkmn_0560;

  /// No description provided for @pkmn_0561.
  ///
  /// In en, this message translates to:
  /// **'Sigilyph'**
  String get pkmn_0561;

  /// No description provided for @pkmn_0562.
  ///
  /// In en, this message translates to:
  /// **'Yamask'**
  String get pkmn_0562;

  /// No description provided for @pkmn_0563.
  ///
  /// In en, this message translates to:
  /// **'Cofagrigus'**
  String get pkmn_0563;

  /// No description provided for @pkmn_0564.
  ///
  /// In en, this message translates to:
  /// **'Tirtouga'**
  String get pkmn_0564;

  /// No description provided for @pkmn_0565.
  ///
  /// In en, this message translates to:
  /// **'Carracosta'**
  String get pkmn_0565;

  /// No description provided for @pkmn_0566.
  ///
  /// In en, this message translates to:
  /// **'Archen'**
  String get pkmn_0566;

  /// No description provided for @pkmn_0567.
  ///
  /// In en, this message translates to:
  /// **'Archeops'**
  String get pkmn_0567;

  /// No description provided for @pkmn_0568.
  ///
  /// In en, this message translates to:
  /// **'Trubbish'**
  String get pkmn_0568;

  /// No description provided for @pkmn_0569.
  ///
  /// In en, this message translates to:
  /// **'Garbodor'**
  String get pkmn_0569;

  /// No description provided for @pkmn_0570.
  ///
  /// In en, this message translates to:
  /// **'Zorua'**
  String get pkmn_0570;

  /// No description provided for @pkmn_0571.
  ///
  /// In en, this message translates to:
  /// **'Zoroark'**
  String get pkmn_0571;

  /// No description provided for @pkmn_0572.
  ///
  /// In en, this message translates to:
  /// **'Minccino'**
  String get pkmn_0572;

  /// No description provided for @pkmn_0573.
  ///
  /// In en, this message translates to:
  /// **'Cinccino'**
  String get pkmn_0573;

  /// No description provided for @pkmn_0574.
  ///
  /// In en, this message translates to:
  /// **'Gothita'**
  String get pkmn_0574;

  /// No description provided for @pkmn_0575.
  ///
  /// In en, this message translates to:
  /// **'Gothorita'**
  String get pkmn_0575;

  /// No description provided for @pkmn_0576.
  ///
  /// In en, this message translates to:
  /// **'Gothitelle'**
  String get pkmn_0576;

  /// No description provided for @pkmn_0577.
  ///
  /// In en, this message translates to:
  /// **'Solosis'**
  String get pkmn_0577;

  /// No description provided for @pkmn_0578.
  ///
  /// In en, this message translates to:
  /// **'Duosion'**
  String get pkmn_0578;

  /// No description provided for @pkmn_0579.
  ///
  /// In en, this message translates to:
  /// **'Reuniclus'**
  String get pkmn_0579;

  /// No description provided for @pkmn_0580.
  ///
  /// In en, this message translates to:
  /// **'Ducklett'**
  String get pkmn_0580;

  /// No description provided for @pkmn_0581.
  ///
  /// In en, this message translates to:
  /// **'Swanna'**
  String get pkmn_0581;

  /// No description provided for @pkmn_0582.
  ///
  /// In en, this message translates to:
  /// **'Vanillite'**
  String get pkmn_0582;

  /// No description provided for @pkmn_0583.
  ///
  /// In en, this message translates to:
  /// **'Vanillish'**
  String get pkmn_0583;

  /// No description provided for @pkmn_0584.
  ///
  /// In en, this message translates to:
  /// **'Vanilluxe'**
  String get pkmn_0584;

  /// No description provided for @pkmn_0585.
  ///
  /// In en, this message translates to:
  /// **'Deerling'**
  String get pkmn_0585;

  /// No description provided for @pkmn_0586.
  ///
  /// In en, this message translates to:
  /// **'Sawsbuck'**
  String get pkmn_0586;

  /// No description provided for @pkmn_0587.
  ///
  /// In en, this message translates to:
  /// **'Emolga'**
  String get pkmn_0587;

  /// No description provided for @pkmn_0588.
  ///
  /// In en, this message translates to:
  /// **'Karrablast'**
  String get pkmn_0588;

  /// No description provided for @pkmn_0589.
  ///
  /// In en, this message translates to:
  /// **'Escavalier'**
  String get pkmn_0589;

  /// No description provided for @pkmn_0590.
  ///
  /// In en, this message translates to:
  /// **'Foongus'**
  String get pkmn_0590;

  /// No description provided for @pkmn_0591.
  ///
  /// In en, this message translates to:
  /// **'Amoonguss'**
  String get pkmn_0591;

  /// No description provided for @pkmn_0592.
  ///
  /// In en, this message translates to:
  /// **'Frillish'**
  String get pkmn_0592;

  /// No description provided for @pkmn_0593.
  ///
  /// In en, this message translates to:
  /// **'Jellicent'**
  String get pkmn_0593;

  /// No description provided for @pkmn_0594.
  ///
  /// In en, this message translates to:
  /// **'Alomomola'**
  String get pkmn_0594;

  /// No description provided for @pkmn_0595.
  ///
  /// In en, this message translates to:
  /// **'Joltik'**
  String get pkmn_0595;

  /// No description provided for @pkmn_0596.
  ///
  /// In en, this message translates to:
  /// **'Galvantula'**
  String get pkmn_0596;

  /// No description provided for @pkmn_0597.
  ///
  /// In en, this message translates to:
  /// **'Ferroseed'**
  String get pkmn_0597;

  /// No description provided for @pkmn_0598.
  ///
  /// In en, this message translates to:
  /// **'Ferrothorn'**
  String get pkmn_0598;

  /// No description provided for @pkmn_0599.
  ///
  /// In en, this message translates to:
  /// **'Klink'**
  String get pkmn_0599;

  /// No description provided for @pkmn_0600.
  ///
  /// In en, this message translates to:
  /// **'Klang'**
  String get pkmn_0600;

  /// No description provided for @pkmn_0601.
  ///
  /// In en, this message translates to:
  /// **'Klinklang'**
  String get pkmn_0601;

  /// No description provided for @pkmn_0602.
  ///
  /// In en, this message translates to:
  /// **'Tynamo'**
  String get pkmn_0602;

  /// No description provided for @pkmn_0603.
  ///
  /// In en, this message translates to:
  /// **'Eelektrik'**
  String get pkmn_0603;

  /// No description provided for @pkmn_0604.
  ///
  /// In en, this message translates to:
  /// **'Eelektross'**
  String get pkmn_0604;

  /// No description provided for @pkmn_0605.
  ///
  /// In en, this message translates to:
  /// **'Elgyem'**
  String get pkmn_0605;

  /// No description provided for @pkmn_0606.
  ///
  /// In en, this message translates to:
  /// **'Beheeyem'**
  String get pkmn_0606;

  /// No description provided for @pkmn_0607.
  ///
  /// In en, this message translates to:
  /// **'Litwick'**
  String get pkmn_0607;

  /// No description provided for @pkmn_0608.
  ///
  /// In en, this message translates to:
  /// **'Lampent'**
  String get pkmn_0608;

  /// No description provided for @pkmn_0609.
  ///
  /// In en, this message translates to:
  /// **'Chandelure'**
  String get pkmn_0609;

  /// No description provided for @pkmn_0610.
  ///
  /// In en, this message translates to:
  /// **'Axew'**
  String get pkmn_0610;

  /// No description provided for @pkmn_0611.
  ///
  /// In en, this message translates to:
  /// **'Fraxure'**
  String get pkmn_0611;

  /// No description provided for @pkmn_0612.
  ///
  /// In en, this message translates to:
  /// **'Haxorus'**
  String get pkmn_0612;

  /// No description provided for @pkmn_0613.
  ///
  /// In en, this message translates to:
  /// **'Cubchoo'**
  String get pkmn_0613;

  /// No description provided for @pkmn_0614.
  ///
  /// In en, this message translates to:
  /// **'Beartic'**
  String get pkmn_0614;

  /// No description provided for @pkmn_0615.
  ///
  /// In en, this message translates to:
  /// **'Cryogonal'**
  String get pkmn_0615;

  /// No description provided for @pkmn_0616.
  ///
  /// In en, this message translates to:
  /// **'Shelmet'**
  String get pkmn_0616;

  /// No description provided for @pkmn_0617.
  ///
  /// In en, this message translates to:
  /// **'Accelgor'**
  String get pkmn_0617;

  /// No description provided for @pkmn_0618.
  ///
  /// In en, this message translates to:
  /// **'Stunfisk'**
  String get pkmn_0618;

  /// No description provided for @pkmn_0619.
  ///
  /// In en, this message translates to:
  /// **'Mienfoo'**
  String get pkmn_0619;

  /// No description provided for @pkmn_0620.
  ///
  /// In en, this message translates to:
  /// **'Mienshao'**
  String get pkmn_0620;

  /// No description provided for @pkmn_0621.
  ///
  /// In en, this message translates to:
  /// **'Druddigon'**
  String get pkmn_0621;

  /// No description provided for @pkmn_0622.
  ///
  /// In en, this message translates to:
  /// **'Golett'**
  String get pkmn_0622;

  /// No description provided for @pkmn_0623.
  ///
  /// In en, this message translates to:
  /// **'Golurk'**
  String get pkmn_0623;

  /// No description provided for @pkmn_0624.
  ///
  /// In en, this message translates to:
  /// **'Pawniard'**
  String get pkmn_0624;

  /// No description provided for @pkmn_0625.
  ///
  /// In en, this message translates to:
  /// **'Bisharp'**
  String get pkmn_0625;

  /// No description provided for @pkmn_0626.
  ///
  /// In en, this message translates to:
  /// **'Bouffalant'**
  String get pkmn_0626;

  /// No description provided for @pkmn_0627.
  ///
  /// In en, this message translates to:
  /// **'Rufflet'**
  String get pkmn_0627;

  /// No description provided for @pkmn_0628.
  ///
  /// In en, this message translates to:
  /// **'Braviary'**
  String get pkmn_0628;

  /// No description provided for @pkmn_0629.
  ///
  /// In en, this message translates to:
  /// **'Vullaby'**
  String get pkmn_0629;

  /// No description provided for @pkmn_0630.
  ///
  /// In en, this message translates to:
  /// **'Mandibuzz'**
  String get pkmn_0630;

  /// No description provided for @pkmn_0631.
  ///
  /// In en, this message translates to:
  /// **'Heatmor'**
  String get pkmn_0631;

  /// No description provided for @pkmn_0632.
  ///
  /// In en, this message translates to:
  /// **'Durant'**
  String get pkmn_0632;

  /// No description provided for @pkmn_0633.
  ///
  /// In en, this message translates to:
  /// **'Deino'**
  String get pkmn_0633;

  /// No description provided for @pkmn_0634.
  ///
  /// In en, this message translates to:
  /// **'Zweilous'**
  String get pkmn_0634;

  /// No description provided for @pkmn_0635.
  ///
  /// In en, this message translates to:
  /// **'Hydreigon'**
  String get pkmn_0635;

  /// No description provided for @pkmn_0636.
  ///
  /// In en, this message translates to:
  /// **'Larvesta'**
  String get pkmn_0636;

  /// No description provided for @pkmn_0637.
  ///
  /// In en, this message translates to:
  /// **'Volcarona'**
  String get pkmn_0637;

  /// No description provided for @pkmn_0638.
  ///
  /// In en, this message translates to:
  /// **'Cobalion'**
  String get pkmn_0638;

  /// No description provided for @pkmn_0639.
  ///
  /// In en, this message translates to:
  /// **'Terrakion'**
  String get pkmn_0639;

  /// No description provided for @pkmn_0640.
  ///
  /// In en, this message translates to:
  /// **'Virizion'**
  String get pkmn_0640;

  /// No description provided for @pkmn_0641.
  ///
  /// In en, this message translates to:
  /// **'Tornadus'**
  String get pkmn_0641;

  /// No description provided for @pkmn_0642.
  ///
  /// In en, this message translates to:
  /// **'Thundurus'**
  String get pkmn_0642;

  /// No description provided for @pkmn_0643.
  ///
  /// In en, this message translates to:
  /// **'Reshiram'**
  String get pkmn_0643;

  /// No description provided for @pkmn_0644.
  ///
  /// In en, this message translates to:
  /// **'Zekrom'**
  String get pkmn_0644;

  /// No description provided for @pkmn_0645.
  ///
  /// In en, this message translates to:
  /// **'Landorus'**
  String get pkmn_0645;

  /// No description provided for @pkmn_0646.
  ///
  /// In en, this message translates to:
  /// **'Kyurem'**
  String get pkmn_0646;

  /// No description provided for @pkmn_0647.
  ///
  /// In en, this message translates to:
  /// **'Keldeo'**
  String get pkmn_0647;

  /// No description provided for @pkmn_0648.
  ///
  /// In en, this message translates to:
  /// **'Meloetta'**
  String get pkmn_0648;

  /// No description provided for @pkmn_0649.
  ///
  /// In en, this message translates to:
  /// **'Genesect'**
  String get pkmn_0649;

  /// No description provided for @pkmn_0650.
  ///
  /// In en, this message translates to:
  /// **'Chespin'**
  String get pkmn_0650;

  /// No description provided for @pkmn_0651.
  ///
  /// In en, this message translates to:
  /// **'Quilladin'**
  String get pkmn_0651;

  /// No description provided for @pkmn_0652.
  ///
  /// In en, this message translates to:
  /// **'Chesnaught'**
  String get pkmn_0652;

  /// No description provided for @pkmn_0653.
  ///
  /// In en, this message translates to:
  /// **'Fennekin'**
  String get pkmn_0653;

  /// No description provided for @pkmn_0654.
  ///
  /// In en, this message translates to:
  /// **'Braixen'**
  String get pkmn_0654;

  /// No description provided for @pkmn_0655.
  ///
  /// In en, this message translates to:
  /// **'Delphox'**
  String get pkmn_0655;

  /// No description provided for @pkmn_0656.
  ///
  /// In en, this message translates to:
  /// **'Froakie'**
  String get pkmn_0656;

  /// No description provided for @pkmn_0657.
  ///
  /// In en, this message translates to:
  /// **'Frogadier'**
  String get pkmn_0657;

  /// No description provided for @pkmn_0658.
  ///
  /// In en, this message translates to:
  /// **'Greninja'**
  String get pkmn_0658;

  /// No description provided for @pkmn_0659.
  ///
  /// In en, this message translates to:
  /// **'Bunnelby'**
  String get pkmn_0659;

  /// No description provided for @pkmn_0660.
  ///
  /// In en, this message translates to:
  /// **'Diggersby'**
  String get pkmn_0660;

  /// No description provided for @pkmn_0661.
  ///
  /// In en, this message translates to:
  /// **'Fletchling'**
  String get pkmn_0661;

  /// No description provided for @pkmn_0662.
  ///
  /// In en, this message translates to:
  /// **'Fletchinder'**
  String get pkmn_0662;

  /// No description provided for @pkmn_0663.
  ///
  /// In en, this message translates to:
  /// **'Talonflame'**
  String get pkmn_0663;

  /// No description provided for @pkmn_0664.
  ///
  /// In en, this message translates to:
  /// **'Scatterbug'**
  String get pkmn_0664;

  /// No description provided for @pkmn_0665.
  ///
  /// In en, this message translates to:
  /// **'Spewpa'**
  String get pkmn_0665;

  /// No description provided for @pkmn_0666.
  ///
  /// In en, this message translates to:
  /// **'Vivillon'**
  String get pkmn_0666;

  /// No description provided for @pkmn_0667.
  ///
  /// In en, this message translates to:
  /// **'Litleo'**
  String get pkmn_0667;

  /// No description provided for @pkmn_0668.
  ///
  /// In en, this message translates to:
  /// **'Pyroar'**
  String get pkmn_0668;

  /// No description provided for @pkmn_0669.
  ///
  /// In en, this message translates to:
  /// **'Flabébé'**
  String get pkmn_0669;

  /// No description provided for @pkmn_0670.
  ///
  /// In en, this message translates to:
  /// **'Floette'**
  String get pkmn_0670;

  /// No description provided for @pkmn_0671.
  ///
  /// In en, this message translates to:
  /// **'Florges'**
  String get pkmn_0671;

  /// No description provided for @pkmn_0672.
  ///
  /// In en, this message translates to:
  /// **'Skiddo'**
  String get pkmn_0672;

  /// No description provided for @pkmn_0673.
  ///
  /// In en, this message translates to:
  /// **'Gogoat'**
  String get pkmn_0673;

  /// No description provided for @pkmn_0674.
  ///
  /// In en, this message translates to:
  /// **'Pancham'**
  String get pkmn_0674;

  /// No description provided for @pkmn_0675.
  ///
  /// In en, this message translates to:
  /// **'Pangoro'**
  String get pkmn_0675;

  /// No description provided for @pkmn_0676.
  ///
  /// In en, this message translates to:
  /// **'Furfrou'**
  String get pkmn_0676;

  /// No description provided for @pkmn_0677.
  ///
  /// In en, this message translates to:
  /// **'Espurr'**
  String get pkmn_0677;

  /// No description provided for @pkmn_0678.
  ///
  /// In en, this message translates to:
  /// **'Meowstic'**
  String get pkmn_0678;

  /// No description provided for @pkmn_0679.
  ///
  /// In en, this message translates to:
  /// **'Honedge'**
  String get pkmn_0679;

  /// No description provided for @pkmn_0680.
  ///
  /// In en, this message translates to:
  /// **'Doublade'**
  String get pkmn_0680;

  /// No description provided for @pkmn_0681.
  ///
  /// In en, this message translates to:
  /// **'Aegislash'**
  String get pkmn_0681;

  /// No description provided for @pkmn_0682.
  ///
  /// In en, this message translates to:
  /// **'Spritzee'**
  String get pkmn_0682;

  /// No description provided for @pkmn_0683.
  ///
  /// In en, this message translates to:
  /// **'Aromatisse'**
  String get pkmn_0683;

  /// No description provided for @pkmn_0684.
  ///
  /// In en, this message translates to:
  /// **'Swirlix'**
  String get pkmn_0684;

  /// No description provided for @pkmn_0685.
  ///
  /// In en, this message translates to:
  /// **'Slurpuff'**
  String get pkmn_0685;

  /// No description provided for @pkmn_0686.
  ///
  /// In en, this message translates to:
  /// **'Inkay'**
  String get pkmn_0686;

  /// No description provided for @pkmn_0687.
  ///
  /// In en, this message translates to:
  /// **'Malamar'**
  String get pkmn_0687;

  /// No description provided for @pkmn_0688.
  ///
  /// In en, this message translates to:
  /// **'Binacle'**
  String get pkmn_0688;

  /// No description provided for @pkmn_0689.
  ///
  /// In en, this message translates to:
  /// **'Barbaracle'**
  String get pkmn_0689;

  /// No description provided for @pkmn_0690.
  ///
  /// In en, this message translates to:
  /// **'Skrelp'**
  String get pkmn_0690;

  /// No description provided for @pkmn_0691.
  ///
  /// In en, this message translates to:
  /// **'Dragalge'**
  String get pkmn_0691;

  /// No description provided for @pkmn_0692.
  ///
  /// In en, this message translates to:
  /// **'Clauncher'**
  String get pkmn_0692;

  /// No description provided for @pkmn_0693.
  ///
  /// In en, this message translates to:
  /// **'Clawitzer'**
  String get pkmn_0693;

  /// No description provided for @pkmn_0694.
  ///
  /// In en, this message translates to:
  /// **'Helioptile'**
  String get pkmn_0694;

  /// No description provided for @pkmn_0695.
  ///
  /// In en, this message translates to:
  /// **'Heliolisk'**
  String get pkmn_0695;

  /// No description provided for @pkmn_0696.
  ///
  /// In en, this message translates to:
  /// **'Tyrunt'**
  String get pkmn_0696;

  /// No description provided for @pkmn_0697.
  ///
  /// In en, this message translates to:
  /// **'Tyrantrum'**
  String get pkmn_0697;

  /// No description provided for @pkmn_0698.
  ///
  /// In en, this message translates to:
  /// **'Amaura'**
  String get pkmn_0698;

  /// No description provided for @pkmn_0699.
  ///
  /// In en, this message translates to:
  /// **'Aurorus'**
  String get pkmn_0699;

  /// No description provided for @pkmn_0700.
  ///
  /// In en, this message translates to:
  /// **'Sylveon'**
  String get pkmn_0700;

  /// No description provided for @pkmn_0701.
  ///
  /// In en, this message translates to:
  /// **'Hawlucha'**
  String get pkmn_0701;

  /// No description provided for @pkmn_0702.
  ///
  /// In en, this message translates to:
  /// **'Dedenne'**
  String get pkmn_0702;

  /// No description provided for @pkmn_0703.
  ///
  /// In en, this message translates to:
  /// **'Carbink'**
  String get pkmn_0703;

  /// No description provided for @pkmn_0704.
  ///
  /// In en, this message translates to:
  /// **'Goomy'**
  String get pkmn_0704;

  /// No description provided for @pkmn_0705.
  ///
  /// In en, this message translates to:
  /// **'Sliggoo'**
  String get pkmn_0705;

  /// No description provided for @pkmn_0706.
  ///
  /// In en, this message translates to:
  /// **'Goodra'**
  String get pkmn_0706;

  /// No description provided for @pkmn_0707.
  ///
  /// In en, this message translates to:
  /// **'Klefki'**
  String get pkmn_0707;

  /// No description provided for @pkmn_0708.
  ///
  /// In en, this message translates to:
  /// **'Phantump'**
  String get pkmn_0708;

  /// No description provided for @pkmn_0709.
  ///
  /// In en, this message translates to:
  /// **'Trevenant'**
  String get pkmn_0709;

  /// No description provided for @pkmn_0710.
  ///
  /// In en, this message translates to:
  /// **'Pumpkaboo'**
  String get pkmn_0710;

  /// No description provided for @pkmn_0711.
  ///
  /// In en, this message translates to:
  /// **'Gourgeist'**
  String get pkmn_0711;

  /// No description provided for @pkmn_0712.
  ///
  /// In en, this message translates to:
  /// **'Bergmite'**
  String get pkmn_0712;

  /// No description provided for @pkmn_0713.
  ///
  /// In en, this message translates to:
  /// **'Avalugg'**
  String get pkmn_0713;

  /// No description provided for @pkmn_0714.
  ///
  /// In en, this message translates to:
  /// **'Noibat'**
  String get pkmn_0714;

  /// No description provided for @pkmn_0715.
  ///
  /// In en, this message translates to:
  /// **'Noivern'**
  String get pkmn_0715;

  /// No description provided for @pkmn_0716.
  ///
  /// In en, this message translates to:
  /// **'Xerneas'**
  String get pkmn_0716;

  /// No description provided for @pkmn_0717.
  ///
  /// In en, this message translates to:
  /// **'Yveltal'**
  String get pkmn_0717;

  /// No description provided for @pkmn_0718.
  ///
  /// In en, this message translates to:
  /// **'Zygarde'**
  String get pkmn_0718;

  /// No description provided for @pkmn_0719.
  ///
  /// In en, this message translates to:
  /// **'Diancie'**
  String get pkmn_0719;

  /// No description provided for @pkmn_0720.
  ///
  /// In en, this message translates to:
  /// **'Hoopa'**
  String get pkmn_0720;

  /// No description provided for @pkmn_0721.
  ///
  /// In en, this message translates to:
  /// **'Volcanion'**
  String get pkmn_0721;

  /// No description provided for @pkmn_0722.
  ///
  /// In en, this message translates to:
  /// **'Rowlet'**
  String get pkmn_0722;

  /// No description provided for @pkmn_0723.
  ///
  /// In en, this message translates to:
  /// **'Dartrix'**
  String get pkmn_0723;

  /// No description provided for @pkmn_0724.
  ///
  /// In en, this message translates to:
  /// **'Decidueye'**
  String get pkmn_0724;

  /// No description provided for @pkmn_0725.
  ///
  /// In en, this message translates to:
  /// **'Litten'**
  String get pkmn_0725;

  /// No description provided for @pkmn_0726.
  ///
  /// In en, this message translates to:
  /// **'Torracat'**
  String get pkmn_0726;

  /// No description provided for @pkmn_0727.
  ///
  /// In en, this message translates to:
  /// **'Incineroar'**
  String get pkmn_0727;

  /// No description provided for @pkmn_0728.
  ///
  /// In en, this message translates to:
  /// **'Popplio'**
  String get pkmn_0728;

  /// No description provided for @pkmn_0729.
  ///
  /// In en, this message translates to:
  /// **'Brionne'**
  String get pkmn_0729;

  /// No description provided for @pkmn_0730.
  ///
  /// In en, this message translates to:
  /// **'Primarina'**
  String get pkmn_0730;

  /// No description provided for @pkmn_0731.
  ///
  /// In en, this message translates to:
  /// **'Pikipek'**
  String get pkmn_0731;

  /// No description provided for @pkmn_0732.
  ///
  /// In en, this message translates to:
  /// **'Trumbeak'**
  String get pkmn_0732;

  /// No description provided for @pkmn_0733.
  ///
  /// In en, this message translates to:
  /// **'Toucannon'**
  String get pkmn_0733;

  /// No description provided for @pkmn_0734.
  ///
  /// In en, this message translates to:
  /// **'Yungoos'**
  String get pkmn_0734;

  /// No description provided for @pkmn_0735.
  ///
  /// In en, this message translates to:
  /// **'Gumshoos'**
  String get pkmn_0735;

  /// No description provided for @pkmn_0736.
  ///
  /// In en, this message translates to:
  /// **'Grubbin'**
  String get pkmn_0736;

  /// No description provided for @pkmn_0737.
  ///
  /// In en, this message translates to:
  /// **'Charjabug'**
  String get pkmn_0737;

  /// No description provided for @pkmn_0738.
  ///
  /// In en, this message translates to:
  /// **'Vikavolt'**
  String get pkmn_0738;

  /// No description provided for @pkmn_0739.
  ///
  /// In en, this message translates to:
  /// **'Crabrawler'**
  String get pkmn_0739;

  /// No description provided for @pkmn_0740.
  ///
  /// In en, this message translates to:
  /// **'Crabominable'**
  String get pkmn_0740;

  /// No description provided for @pkmn_0741.
  ///
  /// In en, this message translates to:
  /// **'Oricorio'**
  String get pkmn_0741;

  /// No description provided for @pkmn_0742.
  ///
  /// In en, this message translates to:
  /// **'Cutiefly'**
  String get pkmn_0742;

  /// No description provided for @pkmn_0743.
  ///
  /// In en, this message translates to:
  /// **'Ribombee'**
  String get pkmn_0743;

  /// No description provided for @pkmn_0744.
  ///
  /// In en, this message translates to:
  /// **'Rockruff'**
  String get pkmn_0744;

  /// No description provided for @pkmn_0745.
  ///
  /// In en, this message translates to:
  /// **'Lycanroc'**
  String get pkmn_0745;

  /// No description provided for @pkmn_0746.
  ///
  /// In en, this message translates to:
  /// **'Wishiwashi'**
  String get pkmn_0746;

  /// No description provided for @pkmn_0747.
  ///
  /// In en, this message translates to:
  /// **'Mareanie'**
  String get pkmn_0747;

  /// No description provided for @pkmn_0748.
  ///
  /// In en, this message translates to:
  /// **'Toxapex'**
  String get pkmn_0748;

  /// No description provided for @pkmn_0749.
  ///
  /// In en, this message translates to:
  /// **'Mudbray'**
  String get pkmn_0749;

  /// No description provided for @pkmn_0750.
  ///
  /// In en, this message translates to:
  /// **'Mudsdale'**
  String get pkmn_0750;

  /// No description provided for @pkmn_0751.
  ///
  /// In en, this message translates to:
  /// **'Dewpider'**
  String get pkmn_0751;

  /// No description provided for @pkmn_0752.
  ///
  /// In en, this message translates to:
  /// **'Araquanid'**
  String get pkmn_0752;

  /// No description provided for @pkmn_0753.
  ///
  /// In en, this message translates to:
  /// **'Fomantis'**
  String get pkmn_0753;

  /// No description provided for @pkmn_0754.
  ///
  /// In en, this message translates to:
  /// **'Lurantis'**
  String get pkmn_0754;

  /// No description provided for @pkmn_0755.
  ///
  /// In en, this message translates to:
  /// **'Morelull'**
  String get pkmn_0755;

  /// No description provided for @pkmn_0756.
  ///
  /// In en, this message translates to:
  /// **'Shiinotic'**
  String get pkmn_0756;

  /// No description provided for @pkmn_0757.
  ///
  /// In en, this message translates to:
  /// **'Salandit'**
  String get pkmn_0757;

  /// No description provided for @pkmn_0758.
  ///
  /// In en, this message translates to:
  /// **'Salazzle'**
  String get pkmn_0758;

  /// No description provided for @pkmn_0759.
  ///
  /// In en, this message translates to:
  /// **'Stufful'**
  String get pkmn_0759;

  /// No description provided for @pkmn_0760.
  ///
  /// In en, this message translates to:
  /// **'Bewear'**
  String get pkmn_0760;

  /// No description provided for @pkmn_0761.
  ///
  /// In en, this message translates to:
  /// **'Bounsweet'**
  String get pkmn_0761;

  /// No description provided for @pkmn_0762.
  ///
  /// In en, this message translates to:
  /// **'Steenee'**
  String get pkmn_0762;

  /// No description provided for @pkmn_0763.
  ///
  /// In en, this message translates to:
  /// **'Tsareena'**
  String get pkmn_0763;

  /// No description provided for @pkmn_0764.
  ///
  /// In en, this message translates to:
  /// **'Comfey'**
  String get pkmn_0764;

  /// No description provided for @pkmn_0765.
  ///
  /// In en, this message translates to:
  /// **'Oranguru'**
  String get pkmn_0765;

  /// No description provided for @pkmn_0766.
  ///
  /// In en, this message translates to:
  /// **'Passimian'**
  String get pkmn_0766;

  /// No description provided for @pkmn_0767.
  ///
  /// In en, this message translates to:
  /// **'Wimpod'**
  String get pkmn_0767;

  /// No description provided for @pkmn_0768.
  ///
  /// In en, this message translates to:
  /// **'Golisopod'**
  String get pkmn_0768;

  /// No description provided for @pkmn_0769.
  ///
  /// In en, this message translates to:
  /// **'Sandygast'**
  String get pkmn_0769;

  /// No description provided for @pkmn_0770.
  ///
  /// In en, this message translates to:
  /// **'Palossand'**
  String get pkmn_0770;

  /// No description provided for @pkmn_0771.
  ///
  /// In en, this message translates to:
  /// **'Pyukumuku'**
  String get pkmn_0771;

  /// No description provided for @pkmn_0772.
  ///
  /// In en, this message translates to:
  /// **'Type: Null'**
  String get pkmn_0772;

  /// No description provided for @pkmn_0773.
  ///
  /// In en, this message translates to:
  /// **'Silvally'**
  String get pkmn_0773;

  /// No description provided for @pkmn_0774.
  ///
  /// In en, this message translates to:
  /// **'Minior'**
  String get pkmn_0774;

  /// No description provided for @pkmn_0775.
  ///
  /// In en, this message translates to:
  /// **'Komala'**
  String get pkmn_0775;

  /// No description provided for @pkmn_0776.
  ///
  /// In en, this message translates to:
  /// **'Turtonator'**
  String get pkmn_0776;

  /// No description provided for @pkmn_0777.
  ///
  /// In en, this message translates to:
  /// **'Togedemaru'**
  String get pkmn_0777;

  /// No description provided for @pkmn_0778.
  ///
  /// In en, this message translates to:
  /// **'Mimikyu'**
  String get pkmn_0778;

  /// No description provided for @pkmn_0779.
  ///
  /// In en, this message translates to:
  /// **'Bruxish'**
  String get pkmn_0779;

  /// No description provided for @pkmn_0780.
  ///
  /// In en, this message translates to:
  /// **'Drampa'**
  String get pkmn_0780;

  /// No description provided for @pkmn_0781.
  ///
  /// In en, this message translates to:
  /// **'Dhelmise'**
  String get pkmn_0781;

  /// No description provided for @pkmn_0782.
  ///
  /// In en, this message translates to:
  /// **'Jangmo-o'**
  String get pkmn_0782;

  /// No description provided for @pkmn_0783.
  ///
  /// In en, this message translates to:
  /// **'Hakamo-o'**
  String get pkmn_0783;

  /// No description provided for @pkmn_0784.
  ///
  /// In en, this message translates to:
  /// **'Kommo-o'**
  String get pkmn_0784;

  /// No description provided for @pkmn_0785.
  ///
  /// In en, this message translates to:
  /// **'Tapu Koko'**
  String get pkmn_0785;

  /// No description provided for @pkmn_0786.
  ///
  /// In en, this message translates to:
  /// **'Tapu Lele'**
  String get pkmn_0786;

  /// No description provided for @pkmn_0787.
  ///
  /// In en, this message translates to:
  /// **'Tapu Bulu'**
  String get pkmn_0787;

  /// No description provided for @pkmn_0788.
  ///
  /// In en, this message translates to:
  /// **'Tapu Fini'**
  String get pkmn_0788;

  /// No description provided for @pkmn_0789.
  ///
  /// In en, this message translates to:
  /// **'Cosmog'**
  String get pkmn_0789;

  /// No description provided for @pkmn_0790.
  ///
  /// In en, this message translates to:
  /// **'Cosmoem'**
  String get pkmn_0790;

  /// No description provided for @pkmn_0791.
  ///
  /// In en, this message translates to:
  /// **'Solgaleo'**
  String get pkmn_0791;

  /// No description provided for @pkmn_0792.
  ///
  /// In en, this message translates to:
  /// **'Lunala'**
  String get pkmn_0792;

  /// No description provided for @pkmn_0793.
  ///
  /// In en, this message translates to:
  /// **'Nihilego'**
  String get pkmn_0793;

  /// No description provided for @pkmn_0794.
  ///
  /// In en, this message translates to:
  /// **'Buzzwole'**
  String get pkmn_0794;

  /// No description provided for @pkmn_0795.
  ///
  /// In en, this message translates to:
  /// **'Pheromosa'**
  String get pkmn_0795;

  /// No description provided for @pkmn_0796.
  ///
  /// In en, this message translates to:
  /// **'Xurkitree'**
  String get pkmn_0796;

  /// No description provided for @pkmn_0797.
  ///
  /// In en, this message translates to:
  /// **'Celesteela'**
  String get pkmn_0797;

  /// No description provided for @pkmn_0798.
  ///
  /// In en, this message translates to:
  /// **'Kartana'**
  String get pkmn_0798;

  /// No description provided for @pkmn_0799.
  ///
  /// In en, this message translates to:
  /// **'Guzzlord'**
  String get pkmn_0799;

  /// No description provided for @pkmn_0800.
  ///
  /// In en, this message translates to:
  /// **'Necrozma'**
  String get pkmn_0800;

  /// No description provided for @pkmn_0801.
  ///
  /// In en, this message translates to:
  /// **'Magearna'**
  String get pkmn_0801;

  /// No description provided for @pkmn_0802.
  ///
  /// In en, this message translates to:
  /// **'Marshadow'**
  String get pkmn_0802;

  /// No description provided for @pkmn_0803.
  ///
  /// In en, this message translates to:
  /// **'Poipole'**
  String get pkmn_0803;

  /// No description provided for @pkmn_0804.
  ///
  /// In en, this message translates to:
  /// **'Naganadel'**
  String get pkmn_0804;

  /// No description provided for @pkmn_0805.
  ///
  /// In en, this message translates to:
  /// **'Stakataka'**
  String get pkmn_0805;

  /// No description provided for @pkmn_0806.
  ///
  /// In en, this message translates to:
  /// **'Blacephalon'**
  String get pkmn_0806;

  /// No description provided for @pkmn_0807.
  ///
  /// In en, this message translates to:
  /// **'Zeraora'**
  String get pkmn_0807;

  /// No description provided for @pkmn_0808.
  ///
  /// In en, this message translates to:
  /// **'Meltan'**
  String get pkmn_0808;

  /// No description provided for @pkmn_0809.
  ///
  /// In en, this message translates to:
  /// **'Melmetal'**
  String get pkmn_0809;

  /// No description provided for @pkmn_0810.
  ///
  /// In en, this message translates to:
  /// **'Grookey'**
  String get pkmn_0810;

  /// No description provided for @pkmn_0811.
  ///
  /// In en, this message translates to:
  /// **'Thwackey'**
  String get pkmn_0811;

  /// No description provided for @pkmn_0812.
  ///
  /// In en, this message translates to:
  /// **'Rillaboom'**
  String get pkmn_0812;

  /// No description provided for @pkmn_0813.
  ///
  /// In en, this message translates to:
  /// **'Scorbunny'**
  String get pkmn_0813;

  /// No description provided for @pkmn_0814.
  ///
  /// In en, this message translates to:
  /// **'Raboot'**
  String get pkmn_0814;

  /// No description provided for @pkmn_0815.
  ///
  /// In en, this message translates to:
  /// **'Cinderace'**
  String get pkmn_0815;

  /// No description provided for @pkmn_0816.
  ///
  /// In en, this message translates to:
  /// **'Sobble'**
  String get pkmn_0816;

  /// No description provided for @pkmn_0817.
  ///
  /// In en, this message translates to:
  /// **'Drizzile'**
  String get pkmn_0817;

  /// No description provided for @pkmn_0818.
  ///
  /// In en, this message translates to:
  /// **'Inteleon'**
  String get pkmn_0818;

  /// No description provided for @pkmn_0819.
  ///
  /// In en, this message translates to:
  /// **'Skwovet'**
  String get pkmn_0819;

  /// No description provided for @pkmn_0820.
  ///
  /// In en, this message translates to:
  /// **'Greedent'**
  String get pkmn_0820;

  /// No description provided for @pkmn_0821.
  ///
  /// In en, this message translates to:
  /// **'Rookidee'**
  String get pkmn_0821;

  /// No description provided for @pkmn_0822.
  ///
  /// In en, this message translates to:
  /// **'Corvisquire'**
  String get pkmn_0822;

  /// No description provided for @pkmn_0823.
  ///
  /// In en, this message translates to:
  /// **'Corviknight'**
  String get pkmn_0823;

  /// No description provided for @pkmn_0824.
  ///
  /// In en, this message translates to:
  /// **'Blipbug'**
  String get pkmn_0824;

  /// No description provided for @pkmn_0825.
  ///
  /// In en, this message translates to:
  /// **'Dottler'**
  String get pkmn_0825;

  /// No description provided for @pkmn_0826.
  ///
  /// In en, this message translates to:
  /// **'Orbeetle'**
  String get pkmn_0826;

  /// No description provided for @pkmn_0827.
  ///
  /// In en, this message translates to:
  /// **'Nickit'**
  String get pkmn_0827;

  /// No description provided for @pkmn_0828.
  ///
  /// In en, this message translates to:
  /// **'Thievul'**
  String get pkmn_0828;

  /// No description provided for @pkmn_0829.
  ///
  /// In en, this message translates to:
  /// **'Gossifleur'**
  String get pkmn_0829;

  /// No description provided for @pkmn_0830.
  ///
  /// In en, this message translates to:
  /// **'Eldegoss'**
  String get pkmn_0830;

  /// No description provided for @pkmn_0831.
  ///
  /// In en, this message translates to:
  /// **'Wooloo'**
  String get pkmn_0831;

  /// No description provided for @pkmn_0832.
  ///
  /// In en, this message translates to:
  /// **'Dubwool'**
  String get pkmn_0832;

  /// No description provided for @pkmn_0833.
  ///
  /// In en, this message translates to:
  /// **'Chewtle'**
  String get pkmn_0833;

  /// No description provided for @pkmn_0834.
  ///
  /// In en, this message translates to:
  /// **'Drednaw'**
  String get pkmn_0834;

  /// No description provided for @pkmn_0835.
  ///
  /// In en, this message translates to:
  /// **'Yamper'**
  String get pkmn_0835;

  /// No description provided for @pkmn_0836.
  ///
  /// In en, this message translates to:
  /// **'Boltund'**
  String get pkmn_0836;

  /// No description provided for @pkmn_0837.
  ///
  /// In en, this message translates to:
  /// **'Rolycoly'**
  String get pkmn_0837;

  /// No description provided for @pkmn_0838.
  ///
  /// In en, this message translates to:
  /// **'Carkol'**
  String get pkmn_0838;

  /// No description provided for @pkmn_0839.
  ///
  /// In en, this message translates to:
  /// **'Coalossal'**
  String get pkmn_0839;

  /// No description provided for @pkmn_0840.
  ///
  /// In en, this message translates to:
  /// **'Applin'**
  String get pkmn_0840;

  /// No description provided for @pkmn_0841.
  ///
  /// In en, this message translates to:
  /// **'Flapple'**
  String get pkmn_0841;

  /// No description provided for @pkmn_0842.
  ///
  /// In en, this message translates to:
  /// **'Appletun'**
  String get pkmn_0842;

  /// No description provided for @pkmn_0843.
  ///
  /// In en, this message translates to:
  /// **'Silicobra'**
  String get pkmn_0843;

  /// No description provided for @pkmn_0844.
  ///
  /// In en, this message translates to:
  /// **'Sandaconda'**
  String get pkmn_0844;

  /// No description provided for @pkmn_0845.
  ///
  /// In en, this message translates to:
  /// **'Cramorant'**
  String get pkmn_0845;

  /// No description provided for @pkmn_0846.
  ///
  /// In en, this message translates to:
  /// **'Arrokuda'**
  String get pkmn_0846;

  /// No description provided for @pkmn_0847.
  ///
  /// In en, this message translates to:
  /// **'Barraskewda'**
  String get pkmn_0847;

  /// No description provided for @pkmn_0848.
  ///
  /// In en, this message translates to:
  /// **'Toxel'**
  String get pkmn_0848;

  /// No description provided for @pkmn_0849.
  ///
  /// In en, this message translates to:
  /// **'Toxtricity'**
  String get pkmn_0849;

  /// No description provided for @pkmn_0850.
  ///
  /// In en, this message translates to:
  /// **'Sizzlipede'**
  String get pkmn_0850;

  /// No description provided for @pkmn_0851.
  ///
  /// In en, this message translates to:
  /// **'Centiskorch'**
  String get pkmn_0851;

  /// No description provided for @pkmn_0852.
  ///
  /// In en, this message translates to:
  /// **'Clobbopus'**
  String get pkmn_0852;

  /// No description provided for @pkmn_0853.
  ///
  /// In en, this message translates to:
  /// **'Grapploct'**
  String get pkmn_0853;

  /// No description provided for @pkmn_0854.
  ///
  /// In en, this message translates to:
  /// **'Sinistea'**
  String get pkmn_0854;

  /// No description provided for @pkmn_0855.
  ///
  /// In en, this message translates to:
  /// **'Polteageist'**
  String get pkmn_0855;

  /// No description provided for @pkmn_0856.
  ///
  /// In en, this message translates to:
  /// **'Hatenna'**
  String get pkmn_0856;

  /// No description provided for @pkmn_0857.
  ///
  /// In en, this message translates to:
  /// **'Hattrem'**
  String get pkmn_0857;

  /// No description provided for @pkmn_0858.
  ///
  /// In en, this message translates to:
  /// **'Hatterene'**
  String get pkmn_0858;

  /// No description provided for @pkmn_0859.
  ///
  /// In en, this message translates to:
  /// **'Impidimp'**
  String get pkmn_0859;

  /// No description provided for @pkmn_0860.
  ///
  /// In en, this message translates to:
  /// **'Morgrem'**
  String get pkmn_0860;

  /// No description provided for @pkmn_0861.
  ///
  /// In en, this message translates to:
  /// **'Grimmsnarl'**
  String get pkmn_0861;

  /// No description provided for @pkmn_0862.
  ///
  /// In en, this message translates to:
  /// **'Obstagoon'**
  String get pkmn_0862;

  /// No description provided for @pkmn_0863.
  ///
  /// In en, this message translates to:
  /// **'Perrserker'**
  String get pkmn_0863;

  /// No description provided for @pkmn_0864.
  ///
  /// In en, this message translates to:
  /// **'Cursola'**
  String get pkmn_0864;

  /// No description provided for @pkmn_0865.
  ///
  /// In en, this message translates to:
  /// **'Sirfetch\'d'**
  String get pkmn_0865;

  /// No description provided for @pkmn_0866.
  ///
  /// In en, this message translates to:
  /// **'Mr. Rime'**
  String get pkmn_0866;

  /// No description provided for @pkmn_0867.
  ///
  /// In en, this message translates to:
  /// **'Runerigus'**
  String get pkmn_0867;

  /// No description provided for @pkmn_0868.
  ///
  /// In en, this message translates to:
  /// **'Milcery'**
  String get pkmn_0868;

  /// No description provided for @pkmn_0869.
  ///
  /// In en, this message translates to:
  /// **'Alcremie'**
  String get pkmn_0869;

  /// No description provided for @pkmn_0870.
  ///
  /// In en, this message translates to:
  /// **'Falinks'**
  String get pkmn_0870;

  /// No description provided for @pkmn_0871.
  ///
  /// In en, this message translates to:
  /// **'Pincurchin'**
  String get pkmn_0871;

  /// No description provided for @pkmn_0872.
  ///
  /// In en, this message translates to:
  /// **'Snom'**
  String get pkmn_0872;

  /// No description provided for @pkmn_0873.
  ///
  /// In en, this message translates to:
  /// **'Frosmoth'**
  String get pkmn_0873;

  /// No description provided for @pkmn_0874.
  ///
  /// In en, this message translates to:
  /// **'Stonjourner'**
  String get pkmn_0874;

  /// No description provided for @pkmn_0875.
  ///
  /// In en, this message translates to:
  /// **'Eiscue'**
  String get pkmn_0875;

  /// No description provided for @pkmn_0876.
  ///
  /// In en, this message translates to:
  /// **'Indeedee'**
  String get pkmn_0876;

  /// No description provided for @pkmn_0877.
  ///
  /// In en, this message translates to:
  /// **'Morpeko'**
  String get pkmn_0877;

  /// No description provided for @pkmn_0878.
  ///
  /// In en, this message translates to:
  /// **'Cufant'**
  String get pkmn_0878;

  /// No description provided for @pkmn_0879.
  ///
  /// In en, this message translates to:
  /// **'Copperajah'**
  String get pkmn_0879;

  /// No description provided for @pkmn_0880.
  ///
  /// In en, this message translates to:
  /// **'Dracozolt'**
  String get pkmn_0880;

  /// No description provided for @pkmn_0881.
  ///
  /// In en, this message translates to:
  /// **'Arctozolt'**
  String get pkmn_0881;

  /// No description provided for @pkmn_0882.
  ///
  /// In en, this message translates to:
  /// **'Dracovish'**
  String get pkmn_0882;

  /// No description provided for @pkmn_0883.
  ///
  /// In en, this message translates to:
  /// **'Arctovish'**
  String get pkmn_0883;

  /// No description provided for @pkmn_0884.
  ///
  /// In en, this message translates to:
  /// **'Duraludon'**
  String get pkmn_0884;

  /// No description provided for @pkmn_0885.
  ///
  /// In en, this message translates to:
  /// **'Dreepy'**
  String get pkmn_0885;

  /// No description provided for @pkmn_0886.
  ///
  /// In en, this message translates to:
  /// **'Drakloak'**
  String get pkmn_0886;

  /// No description provided for @pkmn_0887.
  ///
  /// In en, this message translates to:
  /// **'Dragapult'**
  String get pkmn_0887;

  /// No description provided for @pkmn_0888.
  ///
  /// In en, this message translates to:
  /// **'Zacian'**
  String get pkmn_0888;

  /// No description provided for @pkmn_0889.
  ///
  /// In en, this message translates to:
  /// **'Zamazenta'**
  String get pkmn_0889;

  /// No description provided for @pkmn_0890.
  ///
  /// In en, this message translates to:
  /// **'Eternatus'**
  String get pkmn_0890;

  /// No description provided for @pkmn_0891.
  ///
  /// In en, this message translates to:
  /// **'Kubfu'**
  String get pkmn_0891;

  /// No description provided for @pkmn_0892.
  ///
  /// In en, this message translates to:
  /// **'Urshifu'**
  String get pkmn_0892;

  /// No description provided for @pkmn_0893.
  ///
  /// In en, this message translates to:
  /// **'Zarude'**
  String get pkmn_0893;

  /// No description provided for @pkmn_0894.
  ///
  /// In en, this message translates to:
  /// **'Regieleki'**
  String get pkmn_0894;

  /// No description provided for @pkmn_0895.
  ///
  /// In en, this message translates to:
  /// **'Regidrago'**
  String get pkmn_0895;

  /// No description provided for @pkmn_0896.
  ///
  /// In en, this message translates to:
  /// **'Glastrier'**
  String get pkmn_0896;

  /// No description provided for @pkmn_0897.
  ///
  /// In en, this message translates to:
  /// **'Spectrier'**
  String get pkmn_0897;

  /// No description provided for @pkmn_0898.
  ///
  /// In en, this message translates to:
  /// **'Calyrex'**
  String get pkmn_0898;

  /// No description provided for @pkmn_0899.
  ///
  /// In en, this message translates to:
  /// **'Wyrdeer'**
  String get pkmn_0899;

  /// No description provided for @pkmn_0900.
  ///
  /// In en, this message translates to:
  /// **'Kleavor'**
  String get pkmn_0900;

  /// No description provided for @pkmn_0901.
  ///
  /// In en, this message translates to:
  /// **'Ursaluna'**
  String get pkmn_0901;

  /// No description provided for @pkmn_0902.
  ///
  /// In en, this message translates to:
  /// **'Basculegion'**
  String get pkmn_0902;

  /// No description provided for @pkmn_0903.
  ///
  /// In en, this message translates to:
  /// **'Sneasler'**
  String get pkmn_0903;

  /// No description provided for @pkmn_0904.
  ///
  /// In en, this message translates to:
  /// **'Overqwil'**
  String get pkmn_0904;

  /// No description provided for @pkmn_0905.
  ///
  /// In en, this message translates to:
  /// **'Enamorus'**
  String get pkmn_0905;

  /// No description provided for @pkmn_0906.
  ///
  /// In en, this message translates to:
  /// **'Sprigatito'**
  String get pkmn_0906;

  /// No description provided for @pkmn_0907.
  ///
  /// In en, this message translates to:
  /// **'Floragato'**
  String get pkmn_0907;

  /// No description provided for @pkmn_0908.
  ///
  /// In en, this message translates to:
  /// **'Meowscarada'**
  String get pkmn_0908;

  /// No description provided for @pkmn_0909.
  ///
  /// In en, this message translates to:
  /// **'Fuecoco'**
  String get pkmn_0909;

  /// No description provided for @pkmn_0910.
  ///
  /// In en, this message translates to:
  /// **'Crocalor'**
  String get pkmn_0910;

  /// No description provided for @pkmn_0911.
  ///
  /// In en, this message translates to:
  /// **'Skeledirge'**
  String get pkmn_0911;

  /// No description provided for @pkmn_0912.
  ///
  /// In en, this message translates to:
  /// **'Quaxly'**
  String get pkmn_0912;

  /// No description provided for @pkmn_0913.
  ///
  /// In en, this message translates to:
  /// **'Quaxwell'**
  String get pkmn_0913;

  /// No description provided for @pkmn_0914.
  ///
  /// In en, this message translates to:
  /// **'Quaquaval'**
  String get pkmn_0914;

  /// No description provided for @pkmn_0915.
  ///
  /// In en, this message translates to:
  /// **'Lechonk'**
  String get pkmn_0915;

  /// No description provided for @pkmn_0916.
  ///
  /// In en, this message translates to:
  /// **'Oinkologne'**
  String get pkmn_0916;

  /// No description provided for @pkmn_0917.
  ///
  /// In en, this message translates to:
  /// **'Tarountula'**
  String get pkmn_0917;

  /// No description provided for @pkmn_0918.
  ///
  /// In en, this message translates to:
  /// **'Spidops'**
  String get pkmn_0918;

  /// No description provided for @pkmn_0919.
  ///
  /// In en, this message translates to:
  /// **'Nymble'**
  String get pkmn_0919;

  /// No description provided for @pkmn_0920.
  ///
  /// In en, this message translates to:
  /// **'Lokix'**
  String get pkmn_0920;

  /// No description provided for @pkmn_0921.
  ///
  /// In en, this message translates to:
  /// **'Pawmi'**
  String get pkmn_0921;

  /// No description provided for @pkmn_0922.
  ///
  /// In en, this message translates to:
  /// **'Pawmo'**
  String get pkmn_0922;

  /// No description provided for @pkmn_0923.
  ///
  /// In en, this message translates to:
  /// **'Pawmot'**
  String get pkmn_0923;

  /// No description provided for @pkmn_0924.
  ///
  /// In en, this message translates to:
  /// **'Tandemaus'**
  String get pkmn_0924;

  /// No description provided for @pkmn_0925.
  ///
  /// In en, this message translates to:
  /// **'Maushold'**
  String get pkmn_0925;

  /// No description provided for @pkmn_0926.
  ///
  /// In en, this message translates to:
  /// **'Fidough'**
  String get pkmn_0926;

  /// No description provided for @pkmn_0927.
  ///
  /// In en, this message translates to:
  /// **'Dachsbun'**
  String get pkmn_0927;

  /// No description provided for @pkmn_0928.
  ///
  /// In en, this message translates to:
  /// **'Smoliv'**
  String get pkmn_0928;

  /// No description provided for @pkmn_0929.
  ///
  /// In en, this message translates to:
  /// **'Dolliv'**
  String get pkmn_0929;

  /// No description provided for @pkmn_0930.
  ///
  /// In en, this message translates to:
  /// **'Arboliva'**
  String get pkmn_0930;

  /// No description provided for @pkmn_0931.
  ///
  /// In en, this message translates to:
  /// **'Squawkabilly'**
  String get pkmn_0931;

  /// No description provided for @pkmn_0932.
  ///
  /// In en, this message translates to:
  /// **'Nacli'**
  String get pkmn_0932;

  /// No description provided for @pkmn_0933.
  ///
  /// In en, this message translates to:
  /// **'Naclstack'**
  String get pkmn_0933;

  /// No description provided for @pkmn_0934.
  ///
  /// In en, this message translates to:
  /// **'Garganacl'**
  String get pkmn_0934;

  /// No description provided for @pkmn_0935.
  ///
  /// In en, this message translates to:
  /// **'Charcadet'**
  String get pkmn_0935;

  /// No description provided for @pkmn_0936.
  ///
  /// In en, this message translates to:
  /// **'Armarouge'**
  String get pkmn_0936;

  /// No description provided for @pkmn_0937.
  ///
  /// In en, this message translates to:
  /// **'Ceruledge'**
  String get pkmn_0937;

  /// No description provided for @pkmn_0938.
  ///
  /// In en, this message translates to:
  /// **'Tadbulb'**
  String get pkmn_0938;

  /// No description provided for @pkmn_0939.
  ///
  /// In en, this message translates to:
  /// **'Bellibolt'**
  String get pkmn_0939;

  /// No description provided for @pkmn_0940.
  ///
  /// In en, this message translates to:
  /// **'Wattrel'**
  String get pkmn_0940;

  /// No description provided for @pkmn_0941.
  ///
  /// In en, this message translates to:
  /// **'Kilowattrel'**
  String get pkmn_0941;

  /// No description provided for @pkmn_0942.
  ///
  /// In en, this message translates to:
  /// **'Maschiff'**
  String get pkmn_0942;

  /// No description provided for @pkmn_0943.
  ///
  /// In en, this message translates to:
  /// **'Mabosstiff'**
  String get pkmn_0943;

  /// No description provided for @pkmn_0944.
  ///
  /// In en, this message translates to:
  /// **'Shroodle'**
  String get pkmn_0944;

  /// No description provided for @pkmn_0945.
  ///
  /// In en, this message translates to:
  /// **'Grafaiai'**
  String get pkmn_0945;

  /// No description provided for @pkmn_0946.
  ///
  /// In en, this message translates to:
  /// **'Bramblin'**
  String get pkmn_0946;

  /// No description provided for @pkmn_0947.
  ///
  /// In en, this message translates to:
  /// **'Brambleghast'**
  String get pkmn_0947;

  /// No description provided for @pkmn_0948.
  ///
  /// In en, this message translates to:
  /// **'Toedscool'**
  String get pkmn_0948;

  /// No description provided for @pkmn_0949.
  ///
  /// In en, this message translates to:
  /// **'Toedscruel'**
  String get pkmn_0949;

  /// No description provided for @pkmn_0950.
  ///
  /// In en, this message translates to:
  /// **'Klawf'**
  String get pkmn_0950;

  /// No description provided for @pkmn_0951.
  ///
  /// In en, this message translates to:
  /// **'Capsakid'**
  String get pkmn_0951;

  /// No description provided for @pkmn_0952.
  ///
  /// In en, this message translates to:
  /// **'Scovillain'**
  String get pkmn_0952;

  /// No description provided for @pkmn_0953.
  ///
  /// In en, this message translates to:
  /// **'Rellor'**
  String get pkmn_0953;

  /// No description provided for @pkmn_0954.
  ///
  /// In en, this message translates to:
  /// **'Rabsca'**
  String get pkmn_0954;

  /// No description provided for @pkmn_0955.
  ///
  /// In en, this message translates to:
  /// **'Flittle'**
  String get pkmn_0955;

  /// No description provided for @pkmn_0956.
  ///
  /// In en, this message translates to:
  /// **'Espathra'**
  String get pkmn_0956;

  /// No description provided for @pkmn_0957.
  ///
  /// In en, this message translates to:
  /// **'Tinkatink'**
  String get pkmn_0957;

  /// No description provided for @pkmn_0958.
  ///
  /// In en, this message translates to:
  /// **'Tinkatuff'**
  String get pkmn_0958;

  /// No description provided for @pkmn_0959.
  ///
  /// In en, this message translates to:
  /// **'Tinkaton'**
  String get pkmn_0959;

  /// No description provided for @pkmn_0960.
  ///
  /// In en, this message translates to:
  /// **'Wiglett'**
  String get pkmn_0960;

  /// No description provided for @pkmn_0961.
  ///
  /// In en, this message translates to:
  /// **'Wugtrio'**
  String get pkmn_0961;

  /// No description provided for @pkmn_0962.
  ///
  /// In en, this message translates to:
  /// **'Bombirdier'**
  String get pkmn_0962;

  /// No description provided for @pkmn_0963.
  ///
  /// In en, this message translates to:
  /// **'Finizen'**
  String get pkmn_0963;

  /// No description provided for @pkmn_0964.
  ///
  /// In en, this message translates to:
  /// **'Palafin'**
  String get pkmn_0964;

  /// No description provided for @pkmn_0965.
  ///
  /// In en, this message translates to:
  /// **'Varoom'**
  String get pkmn_0965;

  /// No description provided for @pkmn_0966.
  ///
  /// In en, this message translates to:
  /// **'Revavroom'**
  String get pkmn_0966;

  /// No description provided for @pkmn_0967.
  ///
  /// In en, this message translates to:
  /// **'Cyclizar'**
  String get pkmn_0967;

  /// No description provided for @pkmn_0968.
  ///
  /// In en, this message translates to:
  /// **'Orthworm'**
  String get pkmn_0968;

  /// No description provided for @pkmn_0969.
  ///
  /// In en, this message translates to:
  /// **'Glimmet'**
  String get pkmn_0969;

  /// No description provided for @pkmn_0970.
  ///
  /// In en, this message translates to:
  /// **'Glimmora'**
  String get pkmn_0970;

  /// No description provided for @pkmn_0971.
  ///
  /// In en, this message translates to:
  /// **'Greavard'**
  String get pkmn_0971;

  /// No description provided for @pkmn_0972.
  ///
  /// In en, this message translates to:
  /// **'Houndstone'**
  String get pkmn_0972;

  /// No description provided for @pkmn_0973.
  ///
  /// In en, this message translates to:
  /// **'Flamigo'**
  String get pkmn_0973;

  /// No description provided for @pkmn_0974.
  ///
  /// In en, this message translates to:
  /// **'Cetoddle'**
  String get pkmn_0974;

  /// No description provided for @pkmn_0975.
  ///
  /// In en, this message translates to:
  /// **'Cetitan'**
  String get pkmn_0975;

  /// No description provided for @pkmn_0976.
  ///
  /// In en, this message translates to:
  /// **'Veluza'**
  String get pkmn_0976;

  /// No description provided for @pkmn_0977.
  ///
  /// In en, this message translates to:
  /// **'Dondozo'**
  String get pkmn_0977;

  /// No description provided for @pkmn_0978.
  ///
  /// In en, this message translates to:
  /// **'Tatsugiri'**
  String get pkmn_0978;

  /// No description provided for @pkmn_0979.
  ///
  /// In en, this message translates to:
  /// **'Annihilape'**
  String get pkmn_0979;

  /// No description provided for @pkmn_0980.
  ///
  /// In en, this message translates to:
  /// **'Clodsire'**
  String get pkmn_0980;

  /// No description provided for @pkmn_0981.
  ///
  /// In en, this message translates to:
  /// **'Farigiraf'**
  String get pkmn_0981;

  /// No description provided for @pkmn_0982.
  ///
  /// In en, this message translates to:
  /// **'Dudunsparce'**
  String get pkmn_0982;

  /// No description provided for @pkmn_0983.
  ///
  /// In en, this message translates to:
  /// **'Kingambit'**
  String get pkmn_0983;

  /// No description provided for @pkmn_0984.
  ///
  /// In en, this message translates to:
  /// **'Great Tusk'**
  String get pkmn_0984;

  /// No description provided for @pkmn_0985.
  ///
  /// In en, this message translates to:
  /// **'Scream Tail'**
  String get pkmn_0985;

  /// No description provided for @pkmn_0986.
  ///
  /// In en, this message translates to:
  /// **'Brute Bonnet'**
  String get pkmn_0986;

  /// No description provided for @pkmn_0987.
  ///
  /// In en, this message translates to:
  /// **'Flutter Mane'**
  String get pkmn_0987;

  /// No description provided for @pkmn_0988.
  ///
  /// In en, this message translates to:
  /// **'Slither Wing'**
  String get pkmn_0988;

  /// No description provided for @pkmn_0989.
  ///
  /// In en, this message translates to:
  /// **'Sandy Shocks'**
  String get pkmn_0989;

  /// No description provided for @pkmn_0990.
  ///
  /// In en, this message translates to:
  /// **'Iron Treads'**
  String get pkmn_0990;

  /// No description provided for @pkmn_0991.
  ///
  /// In en, this message translates to:
  /// **'Iron Bundle'**
  String get pkmn_0991;

  /// No description provided for @pkmn_0992.
  ///
  /// In en, this message translates to:
  /// **'Iron Hands'**
  String get pkmn_0992;

  /// No description provided for @pkmn_0993.
  ///
  /// In en, this message translates to:
  /// **'Iron Jugulis'**
  String get pkmn_0993;

  /// No description provided for @pkmn_0994.
  ///
  /// In en, this message translates to:
  /// **'Iron Moth'**
  String get pkmn_0994;

  /// No description provided for @pkmn_0995.
  ///
  /// In en, this message translates to:
  /// **'Iron Thorns'**
  String get pkmn_0995;

  /// No description provided for @pkmn_0996.
  ///
  /// In en, this message translates to:
  /// **'Frigibax'**
  String get pkmn_0996;

  /// No description provided for @pkmn_0997.
  ///
  /// In en, this message translates to:
  /// **'Arctibax'**
  String get pkmn_0997;

  /// No description provided for @pkmn_0998.
  ///
  /// In en, this message translates to:
  /// **'Baxcalibur'**
  String get pkmn_0998;

  /// No description provided for @pkmn_0999.
  ///
  /// In en, this message translates to:
  /// **'Gimmighoul'**
  String get pkmn_0999;

  /// No description provided for @pkmn_1000.
  ///
  /// In en, this message translates to:
  /// **'Gholdengo'**
  String get pkmn_1000;

  /// No description provided for @pkmn_1001.
  ///
  /// In en, this message translates to:
  /// **'Wo-Chien'**
  String get pkmn_1001;

  /// No description provided for @pkmn_1002.
  ///
  /// In en, this message translates to:
  /// **'Chien-Pao'**
  String get pkmn_1002;

  /// No description provided for @pkmn_1003.
  ///
  /// In en, this message translates to:
  /// **'Ting-Lu'**
  String get pkmn_1003;

  /// No description provided for @pkmn_1004.
  ///
  /// In en, this message translates to:
  /// **'Chi-Yu'**
  String get pkmn_1004;

  /// No description provided for @pkmn_1005.
  ///
  /// In en, this message translates to:
  /// **'Roaring Moon'**
  String get pkmn_1005;

  /// No description provided for @pkmn_1006.
  ///
  /// In en, this message translates to:
  /// **'Iron Valiant'**
  String get pkmn_1006;

  /// No description provided for @pkmn_1007.
  ///
  /// In en, this message translates to:
  /// **'Koraidon'**
  String get pkmn_1007;

  /// No description provided for @pkmn_1008.
  ///
  /// In en, this message translates to:
  /// **'Miraidon'**
  String get pkmn_1008;

  /// No description provided for @pkmn_1009.
  ///
  /// In en, this message translates to:
  /// **'Walking Wake'**
  String get pkmn_1009;

  /// No description provided for @pkmn_1010.
  ///
  /// In en, this message translates to:
  /// **'Iron Leaves'**
  String get pkmn_1010;

  /// No description provided for @pkmn_1011.
  ///
  /// In en, this message translates to:
  /// **'Dipplin'**
  String get pkmn_1011;

  /// No description provided for @pkmn_1012.
  ///
  /// In en, this message translates to:
  /// **'Poltchageist'**
  String get pkmn_1012;

  /// No description provided for @pkmn_1013.
  ///
  /// In en, this message translates to:
  /// **'Sinistcha'**
  String get pkmn_1013;

  /// No description provided for @pkmn_1014.
  ///
  /// In en, this message translates to:
  /// **'Okidogi'**
  String get pkmn_1014;

  /// No description provided for @pkmn_1015.
  ///
  /// In en, this message translates to:
  /// **'Munkidori'**
  String get pkmn_1015;

  /// No description provided for @pkmn_1016.
  ///
  /// In en, this message translates to:
  /// **'Fezandipiti'**
  String get pkmn_1016;

  /// No description provided for @pkmn_1017.
  ///
  /// In en, this message translates to:
  /// **'Ogerpon'**
  String get pkmn_1017;

  /// No description provided for @pkmn_1018.
  ///
  /// In en, this message translates to:
  /// **'Archaludon'**
  String get pkmn_1018;

  /// No description provided for @pkmn_1019.
  ///
  /// In en, this message translates to:
  /// **'Hydrapple'**
  String get pkmn_1019;

  /// No description provided for @pkmn_1020.
  ///
  /// In en, this message translates to:
  /// **'Gouging Fire'**
  String get pkmn_1020;

  /// No description provided for @pkmn_1021.
  ///
  /// In en, this message translates to:
  /// **'Raging Bolt'**
  String get pkmn_1021;

  /// No description provided for @pkmn_1022.
  ///
  /// In en, this message translates to:
  /// **'Iron Boulder'**
  String get pkmn_1022;

  /// No description provided for @pkmn_1023.
  ///
  /// In en, this message translates to:
  /// **'Iron Crown'**
  String get pkmn_1023;

  /// No description provided for @pkmn_1024.
  ///
  /// In en, this message translates to:
  /// **'Terapagos'**
  String get pkmn_1024;

  /// No description provided for @pkmn_1025.
  ///
  /// In en, this message translates to:
  /// **'Pecharunt'**
  String get pkmn_1025;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
