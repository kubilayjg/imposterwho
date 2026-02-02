import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_tr.dart';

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
    Locale('tr'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'WHO\'S THE'**
  String get appTitle;

  /// No description provided for @appSubtitle.
  ///
  /// In en, this message translates to:
  /// **'LIAR?'**
  String get appSubtitle;

  /// No description provided for @gameMode.
  ///
  /// In en, this message translates to:
  /// **'GAME MODE'**
  String get gameMode;

  /// No description provided for @classic.
  ///
  /// In en, this message translates to:
  /// **'Classic'**
  String get classic;

  /// No description provided for @classicDesc.
  ///
  /// In en, this message translates to:
  /// **'Gather in the same room and pass the device between players.'**
  String get classicDesc;

  /// No description provided for @online.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get online;

  /// No description provided for @onlineDesc.
  ///
  /// In en, this message translates to:
  /// **'Play in your group chat (WhatsApp, iMessage, etc.)'**
  String get onlineDesc;

  /// No description provided for @players.
  ///
  /// In en, this message translates to:
  /// **'PLAYERS'**
  String get players;

  /// No description provided for @editPlayers.
  ///
  /// In en, this message translates to:
  /// **'EDIT PLAYERS'**
  String get editPlayers;

  /// No description provided for @playerRange.
  ///
  /// In en, this message translates to:
  /// **'3-20 players'**
  String get playerRange;

  /// No description provided for @tapToEdit.
  ///
  /// In en, this message translates to:
  /// **'Tap a name to edit'**
  String get tapToEdit;

  /// No description provided for @addPlayerHint.
  ///
  /// In en, this message translates to:
  /// **'Add player name'**
  String get addPlayerHint;

  /// No description provided for @addPlayer.
  ///
  /// In en, this message translates to:
  /// **'Add Player'**
  String get addPlayer;

  /// No description provided for @editPlayer.
  ///
  /// In en, this message translates to:
  /// **'Edit Player'**
  String get editPlayer;

  /// No description provided for @playerName.
  ///
  /// In en, this message translates to:
  /// **'Player Name'**
  String get playerName;

  /// No description provided for @categories.
  ///
  /// In en, this message translates to:
  /// **'CATEGORIES'**
  String get categories;

  /// No description provided for @selectCategories.
  ///
  /// In en, this message translates to:
  /// **'SELECT CATEGORIES'**
  String get selectCategories;

  /// No description provided for @selectCategoriesDesc.
  ///
  /// In en, this message translates to:
  /// **'Select one or more categories for the game.'**
  String get selectCategoriesDesc;

  /// No description provided for @imposterCount.
  ///
  /// In en, this message translates to:
  /// **'LIARS'**
  String get imposterCount;

  /// No description provided for @selectImposterCount.
  ///
  /// In en, this message translates to:
  /// **'SELECT LIAR COUNT'**
  String get selectImposterCount;

  /// No description provided for @imposterCountDesc.
  ///
  /// In en, this message translates to:
  /// **'With {min}-{max} players, you can have {count} liar(s).'**
  String imposterCountDesc(int min, int max, int count);

  /// No description provided for @nImposters.
  ///
  /// In en, this message translates to:
  /// **'{count} Liar'**
  String nImposters(int count);

  /// No description provided for @timeLimit.
  ///
  /// In en, this message translates to:
  /// **'TIME LIMIT'**
  String get timeLimit;

  /// No description provided for @timeLimitOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get timeLimitOff;

  /// No description provided for @timeLimitOn.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get timeLimitOn;

  /// No description provided for @timeLimitDesc.
  ///
  /// In en, this message translates to:
  /// **'Set a time limit for the discussion phase.'**
  String get timeLimitDesc;

  /// No description provided for @minutes.
  ///
  /// In en, this message translates to:
  /// **'min'**
  String get minutes;

  /// No description provided for @timeRemaining.
  ///
  /// In en, this message translates to:
  /// **'Time Remaining'**
  String get timeRemaining;

  /// No description provided for @timeUp.
  ///
  /// In en, this message translates to:
  /// **'TIME\'S UP!'**
  String get timeUp;

  /// No description provided for @imposterHint.
  ///
  /// In en, this message translates to:
  /// **'LIAR HINT'**
  String get imposterHint;

  /// No description provided for @imposterHintDesc.
  ///
  /// In en, this message translates to:
  /// **'Give liars a hint about the word so they can blend in better.'**
  String get imposterHintDesc;

  /// No description provided for @hint.
  ///
  /// In en, this message translates to:
  /// **'HINT'**
  String get hint;

  /// No description provided for @startGame.
  ///
  /// In en, this message translates to:
  /// **'START GAME'**
  String get startGame;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'CONFIRM'**
  String get confirm;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'CANCEL'**
  String get cancel;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'YES'**
  String get yes;

  /// No description provided for @passPhone.
  ///
  /// In en, this message translates to:
  /// **'PASS THE PHONE'**
  String get passPhone;

  /// No description provided for @yourTurn.
  ///
  /// In en, this message translates to:
  /// **'It\'s your turn!'**
  String get yourTurn;

  /// No description provided for @playerTurn.
  ///
  /// In en, this message translates to:
  /// **'{name}\'s turn!'**
  String playerTurn(String name);

  /// No description provided for @dontTellWord.
  ///
  /// In en, this message translates to:
  /// **'Don\'t tell the word to other players.'**
  String get dontTellWord;

  /// No description provided for @holdToReveal.
  ///
  /// In en, this message translates to:
  /// **'HOLD TO REVEAL'**
  String get holdToReveal;

  /// No description provided for @nextPlayer.
  ///
  /// In en, this message translates to:
  /// **'NEXT PLAYER'**
  String get nextPlayer;

  /// No description provided for @startDiscussion.
  ///
  /// In en, this message translates to:
  /// **'START DISCUSSION'**
  String get startDiscussion;

  /// No description provided for @youAreImposter.
  ///
  /// In en, this message translates to:
  /// **'YOU ARE THE LIAR!'**
  String get youAreImposter;

  /// No description provided for @theWord.
  ///
  /// In en, this message translates to:
  /// **'The word:'**
  String get theWord;

  /// No description provided for @discussion.
  ///
  /// In en, this message translates to:
  /// **'DISCUSSION'**
  String get discussion;

  /// No description provided for @gameStarted.
  ///
  /// In en, this message translates to:
  /// **'Game started! Start talking to catch the liar.'**
  String get gameStarted;

  /// No description provided for @startsDiscussion.
  ///
  /// In en, this message translates to:
  /// **'{name} starts the discussion!'**
  String startsDiscussion(String name);

  /// No description provided for @startsDiscussionSuffix.
  ///
  /// In en, this message translates to:
  /// **'starts the discussion!'**
  String get startsDiscussionSuffix;

  /// No description provided for @showImposter.
  ///
  /// In en, this message translates to:
  /// **'SHOW LIAR & WORD'**
  String get showImposter;

  /// No description provided for @showImposterTitle.
  ///
  /// In en, this message translates to:
  /// **'Show Liar & Word'**
  String get showImposterTitle;

  /// No description provided for @showImposterConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to show the liar and word?'**
  String get showImposterConfirm;

  /// No description provided for @conversationStarter.
  ///
  /// In en, this message translates to:
  /// **'Conversation Starter'**
  String get conversationStarter;

  /// No description provided for @revealImposter.
  ///
  /// In en, this message translates to:
  /// **'Reveal Liar'**
  String get revealImposter;

  /// No description provided for @revealConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to reveal the liar?'**
  String get revealConfirmation;

  /// No description provided for @gameResults.
  ///
  /// In en, this message translates to:
  /// **'Game Results'**
  String get gameResults;

  /// No description provided for @theImposter.
  ///
  /// In en, this message translates to:
  /// **'LIARS:'**
  String get theImposter;

  /// No description provided for @secretWord.
  ///
  /// In en, this message translates to:
  /// **'WORD:'**
  String get secretWord;

  /// No description provided for @newGame.
  ///
  /// In en, this message translates to:
  /// **'New Game'**
  String get newGame;

  /// No description provided for @redoRun.
  ///
  /// In en, this message translates to:
  /// **'REDO RUN'**
  String get redoRun;

  /// No description provided for @exitGame.
  ///
  /// In en, this message translates to:
  /// **'Exit Game?'**
  String get exitGame;

  /// No description provided for @exitGameConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to exit? Your progress will be lost.'**
  String get exitGameConfirm;

  /// No description provided for @dailyItems.
  ///
  /// In en, this message translates to:
  /// **'Daily Items'**
  String get dailyItems;

  /// No description provided for @famousPeople.
  ///
  /// In en, this message translates to:
  /// **'Famous People'**
  String get famousPeople;

  /// No description provided for @foodAndDrinks.
  ///
  /// In en, this message translates to:
  /// **'Food & Drinks'**
  String get foodAndDrinks;

  /// No description provided for @animals.
  ///
  /// In en, this message translates to:
  /// **'Animals'**
  String get animals;

  /// No description provided for @brandsAndLogos.
  ///
  /// In en, this message translates to:
  /// **'Brands & Logos'**
  String get brandsAndLogos;

  /// No description provided for @colorsAndShapes.
  ///
  /// In en, this message translates to:
  /// **'Colors & Shapes'**
  String get colorsAndShapes;

  /// No description provided for @countriesAndCities.
  ///
  /// In en, this message translates to:
  /// **'Countries & Cities'**
  String get countriesAndCities;

  /// No description provided for @premium.
  ///
  /// In en, this message translates to:
  /// **'Premium'**
  String get premium;

  /// No description provided for @invalidSettings.
  ///
  /// In en, this message translates to:
  /// **'Please check your game settings'**
  String get invalidSettings;

  /// No description provided for @minPlayers.
  ///
  /// In en, this message translates to:
  /// **'Minimum 3 players required'**
  String get minPlayers;

  /// No description provided for @maxPlayers.
  ///
  /// In en, this message translates to:
  /// **'Maximum 20 players allowed'**
  String get maxPlayers;

  /// No description provided for @selectAtLeastOneCategory.
  ///
  /// In en, this message translates to:
  /// **'Please select at least one category'**
  String get selectAtLeastOneCategory;

  /// No description provided for @invalidImposterCount.
  ///
  /// In en, this message translates to:
  /// **'Liar count must be at least 1 and less than the number of players'**
  String get invalidImposterCount;

  /// No description provided for @freeGift.
  ///
  /// In en, this message translates to:
  /// **'GET YOUR FREE GIFT'**
  String get freeGift;

  /// No description provided for @freeGiftDesc.
  ///
  /// In en, this message translates to:
  /// **'We have a free gift for you! Did you like the app? Rate us! We\'ll be forever grateful.'**
  String get freeGiftDesc;

  /// No description provided for @supportUs.
  ///
  /// In en, this message translates to:
  /// **'WANT TO SUPPORT US?'**
  String get supportUs;

  /// No description provided for @shareWithFriends.
  ///
  /// In en, this message translates to:
  /// **'SHARE WITH FRIENDS'**
  String get shareWithFriends;

  /// No description provided for @writeReview.
  ///
  /// In en, this message translates to:
  /// **'WRITE A REVIEW'**
  String get writeReview;

  /// No description provided for @help.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get help;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @timeLimitSelectTitle.
  ///
  /// In en, this message translates to:
  /// **'SELECT TIME LIMIT'**
  String get timeLimitSelectTitle;

  /// No description provided for @timeLimitSelectDesc.
  ///
  /// In en, this message translates to:
  /// **'Choose a time limit between 1 and 10 minutes.'**
  String get timeLimitSelectDesc;

  /// No description provided for @minuteSingular.
  ///
  /// In en, this message translates to:
  /// **'Minute'**
  String get minuteSingular;

  /// No description provided for @minutePlural.
  ///
  /// In en, this message translates to:
  /// **'Minutes'**
  String get minutePlural;

  /// No description provided for @settingsChangeLanguage.
  ///
  /// In en, this message translates to:
  /// **'Change Language'**
  String get settingsChangeLanguage;

  /// No description provided for @settingsShareWithFriends.
  ///
  /// In en, this message translates to:
  /// **'Share with Friends'**
  String get settingsShareWithFriends;

  /// No description provided for @settingsTerms.
  ///
  /// In en, this message translates to:
  /// **'Terms of Use'**
  String get settingsTerms;

  /// No description provided for @settingsPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get settingsPrivacy;

  /// No description provided for @settingsRestorePurchases.
  ///
  /// In en, this message translates to:
  /// **'Restore Purchases'**
  String get settingsRestorePurchases;

  /// No description provided for @contactEmail.
  ///
  /// In en, this message translates to:
  /// **'Email: team@imposterwho.com'**
  String get contactEmail;

  /// No description provided for @settingsVersion.
  ///
  /// In en, this message translates to:
  /// **'v1.0.20.37'**
  String get settingsVersion;

  /// No description provided for @howToPlayTitle.
  ///
  /// In en, this message translates to:
  /// **'How to Play'**
  String get howToPlayTitle;

  /// No description provided for @howToPlayStep1.
  ///
  /// In en, this message translates to:
  /// **'Gather 3-5 friends and pass the phone around.'**
  String get howToPlayStep1;

  /// No description provided for @howToPlayStep2.
  ///
  /// In en, this message translates to:
  /// **'Each player swipes to see the secret word - except one person, who will see \"liar\".'**
  String get howToPlayStep2;

  /// No description provided for @howToPlayStep3.
  ///
  /// In en, this message translates to:
  /// **'In turn, players say a word related to the secret word.'**
  String get howToPlayStep3;

  /// No description provided for @howToPlayStep4.
  ///
  /// In en, this message translates to:
  /// **'The liar should imitate without knowing the word and try not to reveal themselves.'**
  String get howToPlayStep4;

  /// No description provided for @howToPlayStep5.
  ///
  /// In en, this message translates to:
  /// **'Keep giving clues and talking until someone thinks they found it.'**
  String get howToPlayStep5;

  /// No description provided for @howToPlayStep6.
  ///
  /// In en, this message translates to:
  /// **'When you\'re ready, vote for who you think the liar is - then tap to see the truth!'**
  String get howToPlayStep6;

  /// No description provided for @giftTitle.
  ///
  /// In en, this message translates to:
  /// **'A Gift Just For You!'**
  String get giftTitle;

  /// No description provided for @giftSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Here is your free gift: Troll Mode is now unlocked!'**
  String get giftSubtitle;

  /// No description provided for @giftBody.
  ///
  /// In en, this message translates to:
  /// **'If you want, you can also rate the app. We\'ll be forever grateful.'**
  String get giftBody;

  /// No description provided for @giftAction.
  ///
  /// In en, this message translates to:
  /// **'OPEN TROLL MODE'**
  String get giftAction;

  /// No description provided for @comingSoonTitle.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get comingSoonTitle;

  /// No description provided for @comingSoonSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Coming soon!'**
  String get comingSoonSubtitle;

  /// No description provided for @comingSoonBody.
  ///
  /// In en, this message translates to:
  /// **'This feature will be available soon.'**
  String get comingSoonBody;

  /// No description provided for @trollMode.
  ///
  /// In en, this message translates to:
  /// **'TROLL MODE'**
  String get trollMode;

  /// No description provided for @trollModeDesc.
  ///
  /// In en, this message translates to:
  /// **'Sometimes everyone becomes the liar - chaos, confusion, and fun!'**
  String get trollModeDesc;

  /// No description provided for @createRoom.
  ///
  /// In en, this message translates to:
  /// **'CREATE ROOM'**
  String get createRoom;

  /// No description provided for @joinRoom.
  ///
  /// In en, this message translates to:
  /// **'JOIN ROOM'**
  String get joinRoom;

  /// No description provided for @roomCode.
  ///
  /// In en, this message translates to:
  /// **'ROOM CODE'**
  String get roomCode;

  /// No description provided for @enterRoomCode.
  ///
  /// In en, this message translates to:
  /// **'ENTER ROOM CODE'**
  String get enterRoomCode;

  /// No description provided for @yourName.
  ///
  /// In en, this message translates to:
  /// **'YOUR NAME'**
  String get yourName;

  /// No description provided for @enterYourName.
  ///
  /// In en, this message translates to:
  /// **'Enter your name'**
  String get enterYourName;

  /// No description provided for @copyCode.
  ///
  /// In en, this message translates to:
  /// **'COPY CODE'**
  String get copyCode;

  /// No description provided for @codeCopied.
  ///
  /// In en, this message translates to:
  /// **'Room code copied!'**
  String get codeCopied;

  /// No description provided for @invalidRoomCode.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid 6-character room code'**
  String get invalidRoomCode;

  /// No description provided for @roomNotFound.
  ///
  /// In en, this message translates to:
  /// **'Room not found or game already started'**
  String get roomNotFound;

  /// No description provided for @waitingForPlayers.
  ///
  /// In en, this message translates to:
  /// **'Waiting for more players...'**
  String get waitingForPlayers;

  /// No description provided for @leaveRoom.
  ///
  /// In en, this message translates to:
  /// **'LEAVE ROOM'**
  String get leaveRoom;

  /// No description provided for @leaveGame.
  ///
  /// In en, this message translates to:
  /// **'LEAVE GAME'**
  String get leaveGame;

  /// No description provided for @category.
  ///
  /// In en, this message translates to:
  /// **'CATEGORY'**
  String get category;

  /// No description provided for @you.
  ///
  /// In en, this message translates to:
  /// **'YOU'**
  String get you;

  /// No description provided for @creating.
  ///
  /// In en, this message translates to:
  /// **'CREATING...'**
  String get creating;

  /// No description provided for @joining.
  ///
  /// In en, this message translates to:
  /// **'JOINING...'**
  String get joining;

  /// No description provided for @starting.
  ///
  /// In en, this message translates to:
  /// **'STARTING...'**
  String get starting;

  /// No description provided for @blendIn.
  ///
  /// In en, this message translates to:
  /// **'Try to blend in!'**
  String get blendIn;

  /// No description provided for @dontShowOthers.
  ///
  /// In en, this message translates to:
  /// **'Don\'t show this to others!'**
  String get dontShowOthers;

  /// No description provided for @showResults.
  ///
  /// In en, this message translates to:
  /// **'SHOW RESULTS'**
  String get showResults;

  /// No description provided for @theImposters.
  ///
  /// In en, this message translates to:
  /// **'THE LIARS'**
  String get theImposters;

  /// No description provided for @theSecretWord.
  ///
  /// In en, this message translates to:
  /// **'THE SECRET WORD'**
  String get theSecretWord;

  /// No description provided for @nextRound.
  ///
  /// In en, this message translates to:
  /// **'NEXT ROUND'**
  String get nextRound;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;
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
      <String>['en', 'tr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'tr':
      return AppLocalizationsTr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
