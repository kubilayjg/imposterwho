// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'WHO\'S THE';

  @override
  String get appSubtitle => 'LIAR?';

  @override
  String get gameMode => 'GAME MODE';

  @override
  String get classic => 'Classic';

  @override
  String get classicDesc =>
      'Gather in the same room and pass the device between players.';

  @override
  String get online => 'Online';

  @override
  String get onlineDesc => 'Play in your group chat (WhatsApp, iMessage, etc.)';

  @override
  String get players => 'PLAYERS';

  @override
  String get editPlayers => 'EDIT PLAYERS';

  @override
  String get playerRange => '3-20 players';

  @override
  String get tapToEdit => 'Tap a name to edit';

  @override
  String get addPlayerHint => 'Add player name';

  @override
  String get addPlayer => 'Add Player';

  @override
  String get editPlayer => 'Edit Player';

  @override
  String get playerName => 'Player Name';

  @override
  String get categories => 'CATEGORIES';

  @override
  String get selectCategories => 'SELECT CATEGORIES';

  @override
  String get selectCategoriesDesc =>
      'Select one or more categories for the game.';

  @override
  String get imposterCount => 'LIARS';

  @override
  String get selectImposterCount => 'SELECT LIAR COUNT';

  @override
  String imposterCountDesc(int min, int max, int count) {
    return 'With $min-$max players, you can have $count liar(s).';
  }

  @override
  String nImposters(int count) {
    return '$count Liar';
  }

  @override
  String get timeLimit => 'TIME LIMIT';

  @override
  String get timeLimitOff => 'Off';

  @override
  String get timeLimitOn => 'On';

  @override
  String get timeLimitDesc => 'Set a time limit for the discussion phase.';

  @override
  String get minutes => 'min';

  @override
  String get timeRemaining => 'Time Remaining';

  @override
  String get timeUp => 'TIME\'S UP!';

  @override
  String get imposterHint => 'LIAR HINT';

  @override
  String get imposterHintDesc =>
      'Give liars a hint about the word so they can blend in better.';

  @override
  String get hint => 'HINT';

  @override
  String get startGame => 'START GAME';

  @override
  String get confirm => 'CONFIRM';

  @override
  String get cancel => 'CANCEL';

  @override
  String get yes => 'YES';

  @override
  String get passPhone => 'PASS THE PHONE';

  @override
  String get yourTurn => 'It\'s your turn!';

  @override
  String playerTurn(String name) {
    return '$name\'s turn!';
  }

  @override
  String get dontTellWord => 'Don\'t tell the word to other players.';

  @override
  String get holdToReveal => 'HOLD TO REVEAL';

  @override
  String get nextPlayer => 'NEXT PLAYER';

  @override
  String get startDiscussion => 'START DISCUSSION';

  @override
  String get youAreImposter => 'YOU ARE THE LIAR!';

  @override
  String get theWord => 'The word:';

  @override
  String get discussion => 'DISCUSSION';

  @override
  String get gameStarted => 'Game started! Start talking to catch the liar.';

  @override
  String startsDiscussion(String name) {
    return '$name starts the discussion!';
  }

  @override
  String get startsDiscussionSuffix => 'starts the discussion!';

  @override
  String get showImposter => 'SHOW LIAR & WORD';

  @override
  String get showImposterTitle => 'Show Liar & Word';

  @override
  String get showImposterConfirm =>
      'Are you sure you want to show the liar and word?';

  @override
  String get conversationStarter => 'Conversation Starter';

  @override
  String get revealImposter => 'Reveal Liar';

  @override
  String get revealConfirmation => 'Are you sure you want to reveal the liar?';

  @override
  String get gameResults => 'Game Results';

  @override
  String get theImposter => 'LIARS:';

  @override
  String get secretWord => 'WORD:';

  @override
  String get newGame => 'New Game';

  @override
  String get redoRun => 'REDO RUN';

  @override
  String get exitGame => 'Exit Game?';

  @override
  String get exitGameConfirm =>
      'Are you sure you want to exit? Your progress will be lost.';

  @override
  String get dailyItems => 'Daily Items';

  @override
  String get famousPeople => 'Famous People';

  @override
  String get foodAndDrinks => 'Food & Drinks';

  @override
  String get animals => 'Animals';

  @override
  String get brandsAndLogos => 'Brands & Logos';

  @override
  String get colorsAndShapes => 'Colors & Shapes';

  @override
  String get countriesAndCities => 'Countries & Cities';

  @override
  String get premium => 'Premium';

  @override
  String get invalidSettings => 'Please check your game settings';

  @override
  String get minPlayers => 'Minimum 3 players required';

  @override
  String get maxPlayers => 'Maximum 20 players allowed';

  @override
  String get selectAtLeastOneCategory => 'Please select at least one category';

  @override
  String get invalidImposterCount =>
      'Liar count must be at least 1 and less than the number of players';

  @override
  String get freeGift => 'GET YOUR FREE GIFT';

  @override
  String get freeGiftDesc =>
      'We have a free gift for you! Did you like the app? Rate us! We\'ll be forever grateful.';

  @override
  String get supportUs => 'WANT TO SUPPORT US?';

  @override
  String get shareWithFriends => 'SHARE WITH FRIENDS';

  @override
  String get writeReview => 'WRITE A REVIEW';

  @override
  String get help => 'Help';

  @override
  String get settings => 'Settings';

  @override
  String get timeLimitSelectTitle => 'SELECT TIME LIMIT';

  @override
  String get timeLimitSelectDesc =>
      'Choose a time limit between 1 and 10 minutes.';

  @override
  String get minuteSingular => 'Minute';

  @override
  String get minutePlural => 'Minutes';

  @override
  String get settingsChangeLanguage => 'Change Language';

  @override
  String get settingsShareWithFriends => 'Share with Friends';

  @override
  String get settingsTerms => 'Terms of Use';

  @override
  String get settingsPrivacy => 'Privacy';

  @override
  String get settingsRestorePurchases => 'Restore Purchases';

  @override
  String get contactEmail => 'Email: team@imposterwho.com';

  @override
  String get settingsVersion => 'v1.0.20.37';

  @override
  String get howToPlayTitle => 'How to Play';

  @override
  String get howToPlayStep1 => 'Gather 3-5 friends and pass the phone around.';

  @override
  String get howToPlayStep2 =>
      'Each player swipes to see the secret word - except one person, who will see \"liar\".';

  @override
  String get howToPlayStep3 =>
      'In turn, players say a word related to the secret word.';

  @override
  String get howToPlayStep4 =>
      'The liar should imitate without knowing the word and try not to reveal themselves.';

  @override
  String get howToPlayStep5 =>
      'Keep giving clues and talking until someone thinks they found it.';

  @override
  String get howToPlayStep6 =>
      'When you\'re ready, vote for who you think the liar is - then tap to see the truth!';

  @override
  String get giftTitle => 'A Gift Just For You!';

  @override
  String get giftSubtitle =>
      'Here is your free gift: Troll Mode is now unlocked!';

  @override
  String get giftBody =>
      'If you want, you can also rate the app. We\'ll be forever grateful.';

  @override
  String get giftAction => 'OPEN TROLL MODE';

  @override
  String get comingSoonTitle => 'Coming soon';

  @override
  String get comingSoonSubtitle => 'Coming soon!';

  @override
  String get comingSoonBody => 'This feature will be available soon.';

  @override
  String get trollMode => 'TROLL MODE';

  @override
  String get trollModeDesc =>
      'Sometimes everyone becomes the liar - chaos, confusion, and fun!';

  @override
  String get createRoom => 'CREATE ROOM';

  @override
  String get joinRoom => 'JOIN ROOM';

  @override
  String get roomCode => 'ROOM CODE';

  @override
  String get enterRoomCode => 'ENTER ROOM CODE';

  @override
  String get yourName => 'YOUR NAME';

  @override
  String get enterYourName => 'Enter your name';

  @override
  String get copyCode => 'COPY CODE';

  @override
  String get codeCopied => 'Room code copied!';

  @override
  String get invalidRoomCode => 'Please enter a valid 6-character room code';

  @override
  String get roomNotFound => 'Room not found or game already started';

  @override
  String get waitingForPlayers => 'Waiting for more players...';

  @override
  String get leaveRoom => 'LEAVE ROOM';

  @override
  String get leaveGame => 'LEAVE GAME';

  @override
  String get category => 'CATEGORY';

  @override
  String get you => 'YOU';

  @override
  String get creating => 'CREATING...';

  @override
  String get joining => 'JOINING...';

  @override
  String get starting => 'STARTING...';

  @override
  String get blendIn => 'Try to blend in!';

  @override
  String get dontShowOthers => 'Don\'t show this to others!';

  @override
  String get showResults => 'SHOW RESULTS';

  @override
  String get theImposters => 'THE LIARS';

  @override
  String get theSecretWord => 'THE SECRET WORD';

  @override
  String get nextRound => 'NEXT ROUND';

  @override
  String get back => 'Back';
}
