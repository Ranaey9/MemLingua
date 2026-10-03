// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get l10nSmartestWayToLearn => 'The smartest way to learn words';

  @override
  String get l10nEmail => 'Email';

  @override
  String get l10nEmailRequired => 'Email is required';

  @override
  String get l10nEnterValidEmail => 'Please enter a valid email';

  @override
  String get l10nPassword => 'Password';

  @override
  String get l10nPasswordRequired => 'Password is required';

  @override
  String get l10nPasswordMinLength => 'Password must be at least 6 characters';

  @override
  String get l10nLogin => 'Login';

  @override
  String get l10nOr => 'or';

  @override
  String get l10nDontHaveAccount => 'Don\'t have an account? ';

  @override
  String get l10nSignUp => 'Sign Up';

  @override
  String get l10nCreateAccount => 'Create Account';

  @override
  String get l10nSignUpToStartLearning => 'Sign up to start learning';

  @override
  String get l10nFullName => 'Full Name';

  @override
  String get l10nNameRequired => 'Name is required';

  @override
  String get l10nConfirmPassword => 'Confirm Password';

  @override
  String get l10nConfirmPasswordRequired => 'Confirm password is required';

  @override
  String get l10nPasswordsDoNotMatch => 'Passwords do not match';

  @override
  String get l10nAlreadyHaveAccount => 'Already have an account? ';

  @override
  String get l10nContinueWithGoogle => 'Continue with Google';

  @override
  String get l10nSelectLanguage => 'Select Language';

  @override
  String get l10nNext => 'Next';

  @override
  String get l10nContinueWithApple => 'Continue with Apple';

  @override
  String get l10nLoginFailed => 'Login failed';

  @override
  String get l10nSignUpFailed => 'Sign up failed';

  @override
  String get l10nError => 'Error';

  @override
  String get appName => 'MemLingua';

  @override
  String get selectLanguageHint => 'Select';

  @override
  String get skipButton => 'Skip';

  @override
  String get myDeckListTitle => 'My Word Decks';

  @override
  String get addDeckTitle => 'Add New Folder';

  @override
  String get folderNameHint => 'Folder name (e.g., IELTS)';

  @override
  String get cancel => 'Cancel';

  @override
  String get create => 'Create';

  @override
  String get emptyDecks => 'No folders added yet. Click the + button.';

  @override
  String get noWordsInDeck =>
      'No words in this deck yet.\nYou can add them using the button below.';

  @override
  String get addCard => 'Add Card';

  @override
  String get englishWord => 'English Word';

  @override
  String get turkishMeaning => 'Turkish Meaning';

  @override
  String get add => 'Add';

  @override
  String get newCardTitle => 'Add New Word Card';

  @override
  String get englishWordHint => 'e.g., Apple';

  @override
  String get turkishMeaningHint => 'e.g., Elma';

  @override
  String get homeMenu => 'Home';

  @override
  String get decksMenu => 'Decks';

  @override
  String get settingsMenu => 'Settings';

  @override
  String get streakTitle => 'Streak';

  @override
  String get learnedWordsTitle => 'Learned';

  @override
  String get dailyGoalTitle => 'Daily Goal';

  @override
  String get workspaceTitle => 'Workspace';

  @override
  String get myDeckSubtitle => 'Folders and cards you created';

  @override
  String get solveQuizTitle => 'Take a Quiz';

  @override
  String get solveQuizSubtitle => 'Test what you have learned';

  @override
  String get comingSoon => 'This feature is coming soon';

  @override
  String get streakDayLabel => 'day Streak';

  @override
  String get streakMotivation =>
      'Consistent study boosts language skills 5x faster!';

  @override
  String get quizTitle => 'Take a Quiz';

  @override
  String get quizSubtitle => 'Quiz Module is Getting Ready...';

  @override
  String get quizComingSoon =>
      'Soon you will be able to test\nthe words you\'ve learned here!';

  @override
  String get myDecksTitle => 'My Word Decks';

  @override
  String get createNewDeckTitle => 'Create New Deck';

  @override
  String get deckNameLabel => 'Deck Name';

  @override
  String get deckNameHint => 'e.g., Travel Words';

  @override
  String get deckDescriptionLabel => 'Description';

  @override
  String get deckDescriptionHint => 'What kind of words are in this deck?';

  @override
  String get defaultDeckDescription => 'Custom created word deck.';

  @override
  String get saveDeckButton => 'Save Deck';

  @override
  String get newDeckButton => 'New Deck';

  @override
  String wordCountLabel(int count) {
    return '$count Words';
  }

  @override
  String get profileTitle => 'Profile & Statistics';

  @override
  String get streakStatsTitle => 'Daily Streak';

  @override
  String get learnedWordsStatsTitle => 'Learned Words';

  @override
  String get quizzesTakenStatsTitle => 'Quizzes Taken';

  @override
  String get accuracyStatsTitle => 'Accuracy Rate';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get preferencesSectionTitle => 'PREFERENCES';

  @override
  String get generalSectionTitle => 'GENERAL';

  @override
  String get notificationsSettingTitle => 'Daily Reminders';

  @override
  String get notificationsSettingSubtitle => 'Get notified to keep your streak';

  @override
  String get darkModeSettingTitle => 'Dark Mode';

  @override
  String get darkModeSettingSubtitle => 'Enable dark appearance';

  @override
  String get languageSettingTitle => 'App Language';

  @override
  String get quizResultGreat => 'Great!';

  @override
  String get quizResultGoodTry => 'Good Try!';

  @override
  String quizResultScore(int score, int total, int percentage) {
    return '$score / $total correct ($percentage%)';
  }

  @override
  String get returnToHome => 'Return to Home';

  @override
  String get quizNotEnoughCards => 'At least 4 cards are required for the quiz';

  @override
  String get quizNotEnoughCardsDesc =>
      'You can start taking quizzes by adding cards to your decks.';

  @override
  String get quizMeaningQuestion => 'What does this word mean?';

  @override
  String get quizNextQuestion => 'Next Question';

  @override
  String get quizComplete => 'Complete Quiz';

  @override
  String get deckDeleted => 'Deck successfully deleted';

  @override
  String get noCardsYet => 'No cards yet';

  @override
  String get noCardsYetDesc =>
      'You haven\'t added any cards to this deck yet. You can add new cards from the section below.';

  @override
  String get frontSideLabel => 'Front Side (English)';

  @override
  String get frontSideHint => 'e.g., Apple';

  @override
  String get backSideLabel => 'Back Side (Turkish)';

  @override
  String get backSideHint => 'e.g., Elma';

  @override
  String get exampleSentenceLabel => 'Example Sentence (Optional)';

  @override
  String get addCardButton => 'Add Card';

  @override
  String get defaultUserName => 'User';

  @override
  String get studyCompletedTitle => 'Congratulations!';

  @override
  String get studyCompletedDesc =>
      'You have studied all the cards in this deck for today.';

  @override
  String get returnToCards => 'Return to Cards';

  @override
  String get studyDontKnow => 'Don\'t Know';

  @override
  String get studyHard => 'Hard';

  @override
  String get studyGood => 'Good';

  @override
  String get studyEasy => 'Easy';

  @override
  String get studyExample => 'Example';
}
