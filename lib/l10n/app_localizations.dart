import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_zh.dart';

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
    Locale('ar'),
    Locale('bn'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('pt'),
    Locale('ru'),
    Locale('tr'),
    Locale('zh'),
  ];

  /// No description provided for @l10nSmartestWayToLearn.
  ///
  /// In tr, this message translates to:
  /// **'Kelime öğrenmenin en akıllı yolu'**
  String get l10nSmartestWayToLearn;

  /// No description provided for @l10nEmail.
  ///
  /// In tr, this message translates to:
  /// **'E-posta'**
  String get l10nEmail;

  /// No description provided for @l10nEmailRequired.
  ///
  /// In tr, this message translates to:
  /// **'E-posta gerekli'**
  String get l10nEmailRequired;

  /// No description provided for @l10nEnterValidEmail.
  ///
  /// In tr, this message translates to:
  /// **'Lütfen geçerli bir e-posta girin'**
  String get l10nEnterValidEmail;

  /// No description provided for @l10nPassword.
  ///
  /// In tr, this message translates to:
  /// **'Şifre'**
  String get l10nPassword;

  /// No description provided for @l10nPasswordRequired.
  ///
  /// In tr, this message translates to:
  /// **'Şifre gerekli'**
  String get l10nPasswordRequired;

  /// No description provided for @l10nPasswordMinLength.
  ///
  /// In tr, this message translates to:
  /// **'Şifre en az 6 karakter olmalıdır'**
  String get l10nPasswordMinLength;

  /// No description provided for @l10nLogin.
  ///
  /// In tr, this message translates to:
  /// **'Giriş Yap'**
  String get l10nLogin;

  /// No description provided for @l10nOr.
  ///
  /// In tr, this message translates to:
  /// **'veya'**
  String get l10nOr;

  /// No description provided for @l10nDontHaveAccount.
  ///
  /// In tr, this message translates to:
  /// **'Hesabınız yok mu? '**
  String get l10nDontHaveAccount;

  /// No description provided for @l10nSignUp.
  ///
  /// In tr, this message translates to:
  /// **'Kayıt Ol'**
  String get l10nSignUp;

  /// No description provided for @l10nCreateAccount.
  ///
  /// In tr, this message translates to:
  /// **'Hesap Oluştur'**
  String get l10nCreateAccount;

  /// No description provided for @l10nSignUpToStartLearning.
  ///
  /// In tr, this message translates to:
  /// **'Öğrenmeye başlamak için kaydolun'**
  String get l10nSignUpToStartLearning;

  /// No description provided for @l10nFullName.
  ///
  /// In tr, this message translates to:
  /// **'Ad Soyad'**
  String get l10nFullName;

  /// No description provided for @l10nNameRequired.
  ///
  /// In tr, this message translates to:
  /// **'Ad gereklidir'**
  String get l10nNameRequired;

  /// No description provided for @l10nConfirmPassword.
  ///
  /// In tr, this message translates to:
  /// **'Şifreyi Onayla'**
  String get l10nConfirmPassword;

  /// No description provided for @l10nConfirmPasswordRequired.
  ///
  /// In tr, this message translates to:
  /// **'Şifre onayı gereklidir'**
  String get l10nConfirmPasswordRequired;

  /// No description provided for @l10nPasswordsDoNotMatch.
  ///
  /// In tr, this message translates to:
  /// **'Şifreler eşleşmiyor'**
  String get l10nPasswordsDoNotMatch;

  /// No description provided for @l10nAlreadyHaveAccount.
  ///
  /// In tr, this message translates to:
  /// **'Zaten hesabınız var mı? '**
  String get l10nAlreadyHaveAccount;

  /// No description provided for @l10nContinueWithGoogle.
  ///
  /// In tr, this message translates to:
  /// **'Google ile Devam Et'**
  String get l10nContinueWithGoogle;

  /// No description provided for @l10nSelectLanguage.
  ///
  /// In tr, this message translates to:
  /// **'Dil Seçin'**
  String get l10nSelectLanguage;

  /// No description provided for @l10nNext.
  ///
  /// In tr, this message translates to:
  /// **'İleri'**
  String get l10nNext;

  /// No description provided for @l10nContinueWithApple.
  ///
  /// In tr, this message translates to:
  /// **'Apple ile Devam Et'**
  String get l10nContinueWithApple;

  /// No description provided for @l10nLoginFailed.
  ///
  /// In tr, this message translates to:
  /// **'Giriş başarısız'**
  String get l10nLoginFailed;

  /// No description provided for @l10nSignUpFailed.
  ///
  /// In tr, this message translates to:
  /// **'Kayıt olma başarısız'**
  String get l10nSignUpFailed;

  /// No description provided for @l10nError.
  ///
  /// In tr, this message translates to:
  /// **'Hata'**
  String get l10nError;

  /// No description provided for @appName.
  ///
  /// In tr, this message translates to:
  /// **'MemLingua'**
  String get appName;

  /// No description provided for @selectLanguageHint.
  ///
  /// In tr, this message translates to:
  /// **'Seç'**
  String get selectLanguageHint;

  /// No description provided for @skipButton.
  ///
  /// In tr, this message translates to:
  /// **'Atla'**
  String get skipButton;

  /// No description provided for @myDeckListTitle.
  ///
  /// In tr, this message translates to:
  /// **'Kelime Destelerim'**
  String get myDeckListTitle;

  /// No description provided for @addDeckTitle.
  ///
  /// In tr, this message translates to:
  /// **'Yeni Klasör Ekle'**
  String get addDeckTitle;

  /// No description provided for @folderNameHint.
  ///
  /// In tr, this message translates to:
  /// **'Klasör adı (örn. IELTS)'**
  String get folderNameHint;

  /// No description provided for @cancel.
  ///
  /// In tr, this message translates to:
  /// **'İptal'**
  String get cancel;

  /// No description provided for @create.
  ///
  /// In tr, this message translates to:
  /// **'Oluştur'**
  String get create;

  /// No description provided for @emptyDecks.
  ///
  /// In tr, this message translates to:
  /// **'Henüz klasör eklenmedi. + butonuna tıklayın.'**
  String get emptyDecks;

  /// No description provided for @noWordsInDeck.
  ///
  /// In tr, this message translates to:
  /// **'Bu destede henüz kelime yok.\nAşağıdaki butonu kullanarak ekleyebilirsiniz.'**
  String get noWordsInDeck;

  /// No description provided for @addCard.
  ///
  /// In tr, this message translates to:
  /// **'Kart Ekle'**
  String get addCard;

  /// No description provided for @englishWord.
  ///
  /// In tr, this message translates to:
  /// **'İngilizce Kelime'**
  String get englishWord;

  /// No description provided for @turkishMeaning.
  ///
  /// In tr, this message translates to:
  /// **'Türkçe Anlamı'**
  String get turkishMeaning;

  /// No description provided for @add.
  ///
  /// In tr, this message translates to:
  /// **'Ekle'**
  String get add;

  /// No description provided for @newCardTitle.
  ///
  /// In tr, this message translates to:
  /// **'Yeni Kelime Kartı Ekle'**
  String get newCardTitle;

  /// No description provided for @englishWordHint.
  ///
  /// In tr, this message translates to:
  /// **'örn: Apple'**
  String get englishWordHint;

  /// No description provided for @turkishMeaningHint.
  ///
  /// In tr, this message translates to:
  /// **'örn: Elma'**
  String get turkishMeaningHint;

  /// No description provided for @homeMenu.
  ///
  /// In tr, this message translates to:
  /// **'Ana Sayfa'**
  String get homeMenu;

  /// No description provided for @decksMenu.
  ///
  /// In tr, this message translates to:
  /// **'Desteler'**
  String get decksMenu;

  /// No description provided for @settingsMenu.
  ///
  /// In tr, this message translates to:
  /// **'Ayarlar'**
  String get settingsMenu;

  /// No description provided for @streakTitle.
  ///
  /// In tr, this message translates to:
  /// **'Devam Serisi'**
  String get streakTitle;

  /// No description provided for @learnedWordsTitle.
  ///
  /// In tr, this message translates to:
  /// **'Öğrenilen'**
  String get learnedWordsTitle;

  /// No description provided for @dailyGoalTitle.
  ///
  /// In tr, this message translates to:
  /// **'Günlük Hedef'**
  String get dailyGoalTitle;

  /// No description provided for @workspaceTitle.
  ///
  /// In tr, this message translates to:
  /// **'Çalışma Alanı'**
  String get workspaceTitle;

  /// No description provided for @myDeckSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Oluşturduğun klasörler ve kartlar'**
  String get myDeckSubtitle;

  /// No description provided for @solveQuizTitle.
  ///
  /// In tr, this message translates to:
  /// **'Test Çöz'**
  String get solveQuizTitle;

  /// No description provided for @solveQuizSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Öğrendiklerini test et'**
  String get solveQuizSubtitle;

  /// No description provided for @comingSoon.
  ///
  /// In tr, this message translates to:
  /// **'Bu özellik yakında eklenecek'**
  String get comingSoon;

  /// No description provided for @streakDayLabel.
  ///
  /// In tr, this message translates to:
  /// **'Gün Seri'**
  String get streakDayLabel;

  /// No description provided for @streakMotivation.
  ///
  /// In tr, this message translates to:
  /// **'Düzenli çalışma dil becerilerini 5 kat daha hızlı geliştirir!'**
  String get streakMotivation;

  /// No description provided for @quizTitle.
  ///
  /// In tr, this message translates to:
  /// **'Test Çöz'**
  String get quizTitle;

  /// No description provided for @quizSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Quiz Modülü Hazırlanıyor...'**
  String get quizSubtitle;

  /// No description provided for @quizComingSoon.
  ///
  /// In tr, this message translates to:
  /// **'Çok yakında burada öğrendiğin\nkelimeleri test edebileceksin!'**
  String get quizComingSoon;

  /// No description provided for @myDecksTitle.
  ///
  /// In tr, this message translates to:
  /// **'Kelime Destelerim'**
  String get myDecksTitle;

  /// No description provided for @createNewDeckTitle.
  ///
  /// In tr, this message translates to:
  /// **'Yeni Deste Oluştur'**
  String get createNewDeckTitle;

  /// No description provided for @deckNameLabel.
  ///
  /// In tr, this message translates to:
  /// **'Deste Adı'**
  String get deckNameLabel;

  /// No description provided for @deckNameHint.
  ///
  /// In tr, this message translates to:
  /// **'Örn: Seyahat Kelimeleri'**
  String get deckNameHint;

  /// No description provided for @deckDescriptionLabel.
  ///
  /// In tr, this message translates to:
  /// **'Açıklama'**
  String get deckDescriptionLabel;

  /// No description provided for @deckDescriptionHint.
  ///
  /// In tr, this message translates to:
  /// **'Bu destede ne tür kelimeler var?'**
  String get deckDescriptionHint;

  /// No description provided for @defaultDeckDescription.
  ///
  /// In tr, this message translates to:
  /// **'Özel oluşturulmuş kelime destesi.'**
  String get defaultDeckDescription;

  /// No description provided for @saveDeckButton.
  ///
  /// In tr, this message translates to:
  /// **'Desteyi Kaydet'**
  String get saveDeckButton;

  /// No description provided for @newDeckButton.
  ///
  /// In tr, this message translates to:
  /// **'Yeni Deste'**
  String get newDeckButton;

  /// No description provided for @wordCountLabel.
  ///
  /// In tr, this message translates to:
  /// **'{count} Kelime'**
  String wordCountLabel(int count);

  /// No description provided for @profileTitle.
  ///
  /// In tr, this message translates to:
  /// **'Profil ve İstatistikler'**
  String get profileTitle;

  /// No description provided for @streakStatsTitle.
  ///
  /// In tr, this message translates to:
  /// **'Günlük Seri'**
  String get streakStatsTitle;

  /// No description provided for @learnedWordsStatsTitle.
  ///
  /// In tr, this message translates to:
  /// **'Öğrenilen Kelime'**
  String get learnedWordsStatsTitle;

  /// No description provided for @quizzesTakenStatsTitle.
  ///
  /// In tr, this message translates to:
  /// **'Çözülen Test'**
  String get quizzesTakenStatsTitle;

  /// No description provided for @accuracyStatsTitle.
  ///
  /// In tr, this message translates to:
  /// **'Doğruluk Oranı'**
  String get accuracyStatsTitle;

  /// No description provided for @settingsTitle.
  ///
  /// In tr, this message translates to:
  /// **'Ayarlar'**
  String get settingsTitle;

  /// No description provided for @preferencesSectionTitle.
  ///
  /// In tr, this message translates to:
  /// **'TERCİHLER'**
  String get preferencesSectionTitle;

  /// No description provided for @generalSectionTitle.
  ///
  /// In tr, this message translates to:
  /// **'GENEL'**
  String get generalSectionTitle;

  /// No description provided for @notificationsSettingTitle.
  ///
  /// In tr, this message translates to:
  /// **'Günlük Hatırlatıcılar'**
  String get notificationsSettingTitle;

  /// No description provided for @notificationsSettingSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Serini kaybetmemen için bildirim al'**
  String get notificationsSettingSubtitle;

  /// No description provided for @darkModeSettingTitle.
  ///
  /// In tr, this message translates to:
  /// **'Koyu Tema'**
  String get darkModeSettingTitle;

  /// No description provided for @darkModeSettingSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Koyu arayüz görünümünü aktifleştir'**
  String get darkModeSettingSubtitle;

  /// No description provided for @languageSettingTitle.
  ///
  /// In tr, this message translates to:
  /// **'Uygulama Dili'**
  String get languageSettingTitle;

  /// No description provided for @quizResultGreat.
  ///
  /// In tr, this message translates to:
  /// **'Harika!'**
  String get quizResultGreat;

  /// No description provided for @quizResultGoodTry.
  ///
  /// In tr, this message translates to:
  /// **'İyi Deneme!'**
  String get quizResultGoodTry;

  /// No description provided for @quizResultScore.
  ///
  /// In tr, this message translates to:
  /// **'{score} / {total} doğru (%{percentage})'**
  String quizResultScore(int score, int total, int percentage);

  /// No description provided for @returnToHome.
  ///
  /// In tr, this message translates to:
  /// **'Ana Sayfaya Dön'**
  String get returnToHome;

  /// No description provided for @quizNotEnoughCards.
  ///
  /// In tr, this message translates to:
  /// **'Quiz için en az 4 kart gerekli'**
  String get quizNotEnoughCards;

  /// No description provided for @quizNotEnoughCardsDesc.
  ///
  /// In tr, this message translates to:
  /// **'Destelerine kart ekleyerek quiz çözmeye başlayabilirsin.'**
  String get quizNotEnoughCardsDesc;

  /// No description provided for @quizMeaningQuestion.
  ///
  /// In tr, this message translates to:
  /// **'Bu kelimenin anlamı nedir?'**
  String get quizMeaningQuestion;

  /// No description provided for @quizNextQuestion.
  ///
  /// In tr, this message translates to:
  /// **'Sonraki Soru'**
  String get quizNextQuestion;

  /// No description provided for @quizComplete.
  ///
  /// In tr, this message translates to:
  /// **'Testi Tamamla'**
  String get quizComplete;

  /// No description provided for @deckDeleted.
  ///
  /// In tr, this message translates to:
  /// **'Deste başarıyla silindi'**
  String get deckDeleted;

  /// No description provided for @noCardsYet.
  ///
  /// In tr, this message translates to:
  /// **'Henüz kart yok'**
  String get noCardsYet;

  /// No description provided for @noCardsYetDesc.
  ///
  /// In tr, this message translates to:
  /// **'Bu desteye henüz kart eklemedin. Alt kısımdaki bölümden yeni kartlar ekleyebilirsin.'**
  String get noCardsYetDesc;

  /// No description provided for @frontSideLabel.
  ///
  /// In tr, this message translates to:
  /// **'Ön Yüz (İngilizce)'**
  String get frontSideLabel;

  /// No description provided for @frontSideHint.
  ///
  /// In tr, this message translates to:
  /// **'Örn: Apple'**
  String get frontSideHint;

  /// No description provided for @backSideLabel.
  ///
  /// In tr, this message translates to:
  /// **'Arka Yüz (Türkçe)'**
  String get backSideLabel;

  /// No description provided for @backSideHint.
  ///
  /// In tr, this message translates to:
  /// **'Örn: Elma'**
  String get backSideHint;

  /// No description provided for @exampleSentenceLabel.
  ///
  /// In tr, this message translates to:
  /// **'Örnek Cümle (İsteğe bağlı)'**
  String get exampleSentenceLabel;

  /// No description provided for @addCardButton.
  ///
  /// In tr, this message translates to:
  /// **'Kart Ekle'**
  String get addCardButton;

  /// No description provided for @defaultUserName.
  ///
  /// In tr, this message translates to:
  /// **'Kullanıcı'**
  String get defaultUserName;

  /// No description provided for @studyCompletedTitle.
  ///
  /// In tr, this message translates to:
  /// **'Tebrikler!'**
  String get studyCompletedTitle;

  /// No description provided for @studyCompletedDesc.
  ///
  /// In tr, this message translates to:
  /// **'Bugünlük bu destedeki tüm kartları çalıştın.'**
  String get studyCompletedDesc;

  /// No description provided for @returnToCards.
  ///
  /// In tr, this message translates to:
  /// **'Kartlara Dön'**
  String get returnToCards;

  /// No description provided for @studyDontKnow.
  ///
  /// In tr, this message translates to:
  /// **'Bilmiyorum'**
  String get studyDontKnow;

  /// No description provided for @studyHard.
  ///
  /// In tr, this message translates to:
  /// **'Zor'**
  String get studyHard;

  /// No description provided for @studyGood.
  ///
  /// In tr, this message translates to:
  /// **'İyi'**
  String get studyGood;

  /// No description provided for @studyEasy.
  ///
  /// In tr, this message translates to:
  /// **'Kolay'**
  String get studyEasy;

  /// No description provided for @studyExample.
  ///
  /// In tr, this message translates to:
  /// **'Örnek'**
  String get studyExample;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'bn',
    'de',
    'en',
    'es',
    'fr',
    'hi',
    'pt',
    'ru',
    'tr',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'bn':
      return AppLocalizationsBn();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'tr':
      return AppLocalizationsTr();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
