// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appTitle => 'KİM';

  @override
  String get appSubtitle => 'YALANCI?';

  @override
  String get gameMode => 'OYUN MODU';

  @override
  String get classic => 'Klasik';

  @override
  String get classicDesc =>
      'Aynı odada toplanın ve cihazı oyuncular arasında geçirin.';

  @override
  String get online => 'Çevrimiçi';

  @override
  String get onlineDesc =>
      'Grup sohbetinizde oynayın (WhatsApp, iMessage, vb.)';

  @override
  String get players => 'OYUNCULAR';

  @override
  String get editPlayers => 'OYUNCULARI DÜZENLE';

  @override
  String get playerRange => '3-20 oyuncu';

  @override
  String get tapToEdit => 'Düzenlemek için bir isme dokunun';

  @override
  String get addPlayerHint => 'Oyuncu adı ekle';

  @override
  String get addPlayer => 'Oyuncu Ekle';

  @override
  String get editPlayer => 'Oyuncu Düzenle';

  @override
  String get playerName => 'Oyuncu Adı';

  @override
  String get categories => 'KATEGORİLER';

  @override
  String get selectCategories => 'KATEGORİLERİ SEÇ';

  @override
  String get selectCategoriesDesc =>
      'Oyun için bir veya daha fazla kategori seçin.';

  @override
  String get imposterCount => 'YALANCI\'LAR';

  @override
  String get selectImposterCount => 'YALANCI SAYISINI SEÇ';

  @override
  String imposterCountDesc(int min, int max, int count) {
    return '$min-$max oyuncu ile $count yalancı olabilir.';
  }

  @override
  String nImposters(int count) {
    return '$count Yalancı';
  }

  @override
  String get timeLimit => 'SÜRE LİMİTİ';

  @override
  String get timeLimitOff => 'Kapalı';

  @override
  String get timeLimitOn => 'Açık';

  @override
  String get timeLimitDesc =>
      'Tartışma aşaması için bir süre limiti belirleyin.';

  @override
  String get minutes => 'dk';

  @override
  String get timeRemaining => 'Kalan Süre';

  @override
  String get timeUp => 'SÜRE DOLDU!';

  @override
  String get imposterHint => 'YALANCI İPUCU';

  @override
  String get imposterHintDesc =>
      'Yalancıların daha iyi karışabilmesi için onlara kelime hakkında bir ipucu verin.';

  @override
  String get hint => 'İPUCU';

  @override
  String get startGame => 'OYUNU BAŞLAT';

  @override
  String get confirm => 'ONAYLA';

  @override
  String get cancel => 'İPTAL';

  @override
  String get yes => 'EVET';

  @override
  String get passPhone => 'TELEFONU VER';

  @override
  String get yourTurn => 'Sırası senin!';

  @override
  String playerTurn(String name) {
    return '$name sırası!';
  }

  @override
  String get dontTellWord => 'Kelimeyi diğer oyunculara söylemeyin.';

  @override
  String get holdToReveal => 'GÖRMEK İÇİN BASILI TUT';

  @override
  String get nextPlayer => 'SIRADAKİ OYUNCU';

  @override
  String get startDiscussion => 'TARTIŞMAYI BAŞLAT';

  @override
  String get youAreImposter => 'SEN YALANCISIN!';

  @override
  String get theWord => 'Kelime:';

  @override
  String get discussion => 'TARTIŞMA';

  @override
  String get gameStarted =>
      'Oyun başladı! Yalancıyı yakalamak için konuşmaya başlayın.';

  @override
  String startsDiscussion(String name) {
    return '$name tartışmayı başlatıyor!';
  }

  @override
  String get startsDiscussionSuffix => 'tartışmayı başlatıyor!';

  @override
  String get showImposter => 'YALANCI\'YI VE KELİMEYİ GÖSTER';

  @override
  String get showImposterTitle => 'Yalancıyı ve Kelimeyi Göster';

  @override
  String get showImposterConfirm =>
      'Yalancıyı ve kelimeyi göstermek istediğinizden emin misiniz?';

  @override
  String get conversationStarter => 'Konuşma Başlatıcı';

  @override
  String get revealImposter => 'Yalancıyı Açıkla';

  @override
  String get revealConfirmation =>
      'Yalancıyı açıklamak istediğinize emin misiniz?';

  @override
  String get gameResults => 'Oyun Sonuçları';

  @override
  String get theImposter => 'YALANCI\'LAR:';

  @override
  String get secretWord => 'KELİME:';

  @override
  String get newGame => 'Yeni Oyun';

  @override
  String get redoRun => 'TEKRAR OYNA';

  @override
  String get exitGame => 'Oyundan Çık?';

  @override
  String get exitGameConfirm =>
      'Çıkmak istediğinizden emin misiniz? İlerlemeniz kaybolacak.';

  @override
  String get dailyItems => 'Günlük Eşyalar';

  @override
  String get famousPeople => 'Ünlü İnsanlar';

  @override
  String get foodAndDrinks => 'Yiyecek ve İçecekler';

  @override
  String get animals => 'Hayvanlar';

  @override
  String get brandsAndLogos => 'Markalar ve Logolar';

  @override
  String get colorsAndShapes => 'Renkler ve Şekiller';

  @override
  String get countriesAndCities => 'Ülkeler ve Şehirler';

  @override
  String get premium => 'Premium';

  @override
  String get invalidSettings => 'Lütfen oyun ayarlarınızı kontrol edin';

  @override
  String get minPlayers => 'En az 3 oyuncu gerekli';

  @override
  String get maxPlayers => 'Maksimum 20 oyuncu izin verilir';

  @override
  String get selectAtLeastOneCategory => 'Lütfen en az bir kategori seçin';

  @override
  String get invalidImposterCount =>
      'Yalancı sayısı en az 1 olmalı ve oyuncu sayısından az olmalıdır';

  @override
  String get freeGift => 'ÜCRETSİZ HEDİYENİ AL';

  @override
  String get freeGiftDesc =>
      'Senin için ücretsiz bir hediyemiz var! Uygulamayı beğendin mi? Bizi değerlendir! Sana sonsuza kadar minnettar olacağız.';

  @override
  String get supportUs => 'BİZİ DESTEKLEMEK İSTER MİSİNİZ?';

  @override
  String get shareWithFriends => 'ARKADAŞLARLA PAYLAŞ';

  @override
  String get writeReview => 'DEĞERLENDİRME YAZ';

  @override
  String get help => 'Yardım';

  @override
  String get settings => 'Ayarlar';

  @override
  String get timeLimitSelectTitle => 'SÜRE LİMİTİ SEÇ';

  @override
  String get timeLimitSelectDesc =>
      '1 ile 10 dakika arasında bir süre limiti seçin';

  @override
  String get minuteSingular => 'Dakika';

  @override
  String get minutePlural => 'Dakika';

  @override
  String get settingsChangeLanguage => 'Dili Değiştir';

  @override
  String get settingsShareWithFriends => 'Arkadaşlarla Paylaş';

  @override
  String get settingsTerms => 'Kullanım Koşulları';

  @override
  String get settingsPrivacy => 'Gizlilik';

  @override
  String get settingsRestorePurchases => 'Satın alımları geri yükle';

  @override
  String get contactEmail => 'E-posta: team@imposterwho.com';

  @override
  String get settingsVersion => 'v1.0.20.37';

  @override
  String get howToPlayTitle => 'Nasıl Oynanır';

  @override
  String get howToPlayStep1 =>
      '3-5 arkadaş toplayın ve telefonu elden ele geçirin.';

  @override
  String get howToPlayStep2 =>
      'Her oyuncu gizli kelimeyi görmek için kaydırır — bir kişi hariç, o \"yalancı\" yazısını görecek.';

  @override
  String get howToPlayStep3 =>
      'Sırayla, oyuncular gizli kelimeyle ilgili bir kelime söyler.';

  @override
  String get howToPlayStep4 =>
      'Yalancı, kelimeyi bilmeden taklit etmeli ve kendini belli etmemeye çalışmalı.';

  @override
  String get howToPlayStep5 =>
      'Birisi bulduğunu düşünene kadar ipuçları vermeye ve konuşmaya devam edin.';

  @override
  String get howToPlayStep6 =>
      'Hazır olduğunuzda, kimin yalancı olduğunu düşünüyorsanız ona oy verin — sonra gerçeği görmek için dokunun!';

  @override
  String get giftTitle => 'Sadece Sen İçin Bir Hediye!';

  @override
  String get giftSubtitle =>
      'İşte ücretsiz hediyen: Troll Mode özelliği artık açıldı!';

  @override
  String get giftBody =>
      'İstersen uygulamayı da değerlendirebilirsin. Sana sonsuza kadar minnettar olacağız 💖';

  @override
  String get giftAction => 'TROLL MODE\'U AÇ';

  @override
  String get comingSoonTitle => 'Yakında';

  @override
  String get comingSoonSubtitle => 'Yakında!';

  @override
  String get comingSoonBody => 'Bu özellik yakında kullanılabilir olacak.';

  @override
  String get trollMode => 'TROLL MODU';

  @override
  String get trollModeDesc =>
      'Bazı turlarda herkes yalancı olur - Kaos, karışıklık ve eğlence!';

  @override
  String get createRoom => 'ODA OLUŞTUR';

  @override
  String get joinRoom => 'ODAYA KATIL';

  @override
  String get roomCode => 'ODA KODU';

  @override
  String get enterRoomCode => 'ODA KODUNU GİR';

  @override
  String get yourName => 'İSMİN';

  @override
  String get enterYourName => 'İsmini gir';

  @override
  String get copyCode => 'KODU KOPYALA';

  @override
  String get codeCopied => 'Oda kodu kopyalandı!';

  @override
  String get invalidRoomCode =>
      'Lütfen geçerli bir 6 karakterlik oda kodu girin';

  @override
  String get roomNotFound => 'Oda bulunamadı veya oyun zaten başlamış';

  @override
  String get waitingForPlayers => 'Daha fazla oyuncu bekleniyor...';

  @override
  String get leaveRoom => 'ODADAN AYRIL';

  @override
  String get leaveGame => 'OYUNDAN AYRIL';

  @override
  String get category => 'KATEGORİ';

  @override
  String get you => 'SEN';

  @override
  String get creating => 'OLUŞTURULUYOR...';

  @override
  String get joining => 'KATILINIYOR...';

  @override
  String get starting => 'BAŞLATILIYOR...';

  @override
  String get blendIn => 'Karışmaya çalış!';

  @override
  String get dontShowOthers => 'Bunu başkalarına gösterme!';

  @override
  String get showResults => 'SONUÇLARI GÖSTER';

  @override
  String get theImposters => 'YALANCI\'LAR';

  @override
  String get theSecretWord => 'GİZLİ KELİME';

  @override
  String get nextRound => 'SONRAKİ TUR';

  @override
  String get back => 'Geri';
}
