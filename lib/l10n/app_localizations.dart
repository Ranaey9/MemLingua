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

  /// Subtitle on the login screen
  ///
  /// In en, this message translates to:
  /// **'The smartest way to learn words'**
  String get l10nSmartestWayToLearn;

  /// No description provided for @l10nEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get l10nEmail;

  /// No description provided for @l10nEmailRequired.
  ///
  /// In en, this message translates to:
  /// **'Email is required'**
  String get l10nEmailRequired;

  /// No description provided for @l10nEnterValidEmail.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email'**
  String get l10nEnterValidEmail;

  /// No description provided for @l10nPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get l10nPassword;

  /// No description provided for @l10nPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Password is required'**
  String get l10nPasswordRequired;

  /// No description provided for @l10nPasswordMinLength.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters'**
  String get l10nPasswordMinLength;

  /// No description provided for @l10nLogin.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get l10nLogin;

  /// No description provided for @l10nOr.
  ///
  /// In en, this message translates to:
  /// **'or'**
  String get l10nOr;

  /// No description provided for @l10nDontHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account? '**
  String get l10nDontHaveAccount;

  /// No description provided for @l10nSignUp.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get l10nSignUp;

  /// No description provided for @l10nCreateAccount.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get l10nCreateAccount;

  /// No description provided for @l10nSignUpToStartLearning.
  ///
  /// In en, this message translates to:
  /// **'Sign up to start learning'**
  String get l10nSignUpToStartLearning;

  /// No description provided for @l10nFullName.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get l10nFullName;

  /// No description provided for @l10nNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Name is required'**
  String get l10nNameRequired;

  /// No description provided for @l10nConfirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get l10nConfirmPassword;

  /// No description provided for @l10nConfirmPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Confirm password is required'**
  String get l10nConfirmPasswordRequired;

  /// No description provided for @l10nPasswordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get l10nPasswordsDoNotMatch;

  /// No description provided for @l10nAlreadyHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? '**
  String get l10nAlreadyHaveAccount;

  /// No description provided for @l10nContinueWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get l10nContinueWithGoogle;

  /// No description provided for @l10nSelectLanguage.
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get l10nSelectLanguage;

  /// No description provided for @l10nNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get l10nNext;

  /// No description provided for @l10nContinueWithApple.
  ///
  /// In en, this message translates to:
  /// **'Continue with Apple'**
  String get l10nContinueWithApple;

  /// No description provided for @l10nLoginFailed.
  ///
  /// In en, this message translates to:
  /// **'Login failed'**
  String get l10nLoginFailed;

  /// No description provided for @l10nSignUpFailed.
  ///
  /// In en, this message translates to:
  /// **'Sign up failed'**
  String get l10nSignUpFailed;

  /// No description provided for @l10nError.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get l10nError;

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'MemLingua'**
  String get appName;

  /// No description provided for @selectLanguageHint.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get selectLanguageHint;

  /// No description provided for @skipButton.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skipButton;

  /// No description provided for @myDeckListTitle.
  ///
  /// In en, this message translates to:
  /// **'My Word Decks'**
  String get myDeckListTitle;

  /// No description provided for @addDeckTitle.
  ///
  /// In en, this message translates to:
  /// **'Add New Folder'**
  String get addDeckTitle;

  /// No description provided for @folderNameHint.
  ///
  /// In en, this message translates to:
  /// **'Folder name (e.g., IELTS)'**
  String get folderNameHint;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @create.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get create;

  /// No description provided for @emptyDecks.
  ///
  /// In en, this message translates to:
  /// **'No folders added yet. Click the + button.'**
  String get emptyDecks;

  /// No description provided for @noWordsInDeck.
  ///
  /// In en, this message translates to:
  /// **'No words in this deck yet.\nYou can add them using the button below.'**
  String get noWordsInDeck;

  /// No description provided for @addCard.
  ///
  /// In en, this message translates to:
  /// **'Add Card'**
  String get addCard;

  /// No description provided for @englishWord.
  ///
  /// In en, this message translates to:
  /// **'English Word'**
  String get englishWord;

  /// No description provided for @turkishMeaning.
  ///
  /// In en, this message translates to:
  /// **'Turkish Meaning'**
  String get turkishMeaning;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @newCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Add New Word Card'**
  String get newCardTitle;

  /// No description provided for @englishWordHint.
  ///
  /// In en, this message translates to:
  /// **'e.g., Apple'**
  String get englishWordHint;

  /// No description provided for @turkishMeaningHint.
  ///
  /// In en, this message translates to:
  /// **'e.g., Elma'**
  String get turkishMeaningHint;

  /// No description provided for @homeMenu.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get homeMenu;

  /// No description provided for @decksMenu.
  ///
  /// In en, this message translates to:
  /// **'Decks'**
  String get decksMenu;

  /// No description provided for @settingsMenu.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsMenu;

  /// No description provided for @streakTitle.
  ///
  /// In en, this message translates to:
  /// **'Streak'**
  String get streakTitle;

  /// No description provided for @learnedWordsTitle.
  ///
  /// In en, this message translates to:
  /// **'Learned'**
  String get learnedWordsTitle;

  /// No description provided for @dailyGoalTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily Goal'**
  String get dailyGoalTitle;

  /// No description provided for @workspaceTitle.
  ///
  /// In en, this message translates to:
  /// **'Workspace'**
  String get workspaceTitle;

  /// No description provided for @myDeckSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Folders and cards you created'**
  String get myDeckSubtitle;

  /// No description provided for @solveQuizTitle.
  ///
  /// In en, this message translates to:
  /// **'Take a Quiz'**
  String get solveQuizTitle;

  /// No description provided for @solveQuizSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Test what you have learned'**
  String get solveQuizSubtitle;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'This feature is coming soon'**
  String get comingSoon;

  /// No description provided for @streakDayLabel.
  ///
  /// In en, this message translates to:
  /// **'day Streak'**
  String get streakDayLabel;

  /// No description provided for @streakMotivation.
  ///
  /// In en, this message translates to:
  /// **'Consistent study boosts language skills 5x faster!'**
  String get streakMotivation;

  /// No description provided for @quizTitle.
  ///
  /// In en, this message translates to:
  /// **'Take a Quiz'**
  String get quizTitle;

  /// No description provided for @quizSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Quiz Module is Getting Ready...'**
  String get quizSubtitle;

  /// No description provided for @quizComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Soon you will be able to test\nthe words you\'ve learned here!'**
  String get quizComingSoon;

  /// No description provided for @myDecksTitle.
  ///
  /// In en, this message translates to:
  /// **'My Word Decks'**
  String get myDecksTitle;

  /// No description provided for @createNewDeckTitle.
  ///
  /// In en, this message translates to:
  /// **'Create New Deck'**
  String get createNewDeckTitle;

  /// No description provided for @deckNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Deck Name'**
  String get deckNameLabel;

  /// No description provided for @deckNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g., Travel Words'**
  String get deckNameHint;

  /// No description provided for @deckDescriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get deckDescriptionLabel;

  /// No description provided for @deckDescriptionHint.
  ///
  /// In en, this message translates to:
  /// **'What kind of words are in this deck?'**
  String get deckDescriptionHint;

  /// No description provided for @defaultDeckDescription.
  ///
  /// In en, this message translates to:
  /// **'Custom created word deck.'**
  String get defaultDeckDescription;

  /// No description provided for @saveDeckButton.
  ///
  /// In en, this message translates to:
  /// **'Save Deck'**
  String get saveDeckButton;

  /// No description provided for @newDeckButton.
  ///
  /// In en, this message translates to:
  /// **'New Deck'**
  String get newDeckButton;

  /// No description provided for @wordCountLabel.
  ///
  /// In en, this message translates to:
  /// **'{count} Words'**
  String wordCountLabel(int count);

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile & Statistics'**
  String get profileTitle;

  /// No description provided for @streakStatsTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily Streak'**
  String get streakStatsTitle;

  /// No description provided for @learnedWordsStatsTitle.
  ///
  /// In en, this message translates to:
  /// **'Learned Words'**
  String get learnedWordsStatsTitle;

  /// No description provided for @quizzesTakenStatsTitle.
  ///
  /// In en, this message translates to:
  /// **'Quizzes Taken'**
  String get quizzesTakenStatsTitle;

  /// No description provided for @accuracyStatsTitle.
  ///
  /// In en, this message translates to:
  /// **'Accuracy Rate'**
  String get accuracyStatsTitle;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @preferencesSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'PREFERENCES'**
  String get preferencesSectionTitle;

  /// No description provided for @generalSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'GENERAL'**
  String get generalSectionTitle;

  /// No description provided for @notificationsSettingTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily Reminders'**
  String get notificationsSettingTitle;

  /// No description provided for @notificationsSettingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Get notified to keep your streak'**
  String get notificationsSettingSubtitle;

  /// No description provided for @darkModeSettingTitle.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get darkModeSettingTitle;

  /// No description provided for @darkModeSettingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enable dark appearance'**
  String get darkModeSettingSubtitle;

  /// No description provided for @languageSettingTitle.
  ///
  /// In en, this message translates to:
  /// **'App Language'**
  String get languageSettingTitle;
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
