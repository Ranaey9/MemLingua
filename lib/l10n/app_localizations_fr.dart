// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get l10nSmartestWayToLearn =>
      'La façon la plus intelligente d\'apprendre des mots';

  @override
  String get l10nEmail => 'E-mail';

  @override
  String get l10nEmailRequired => 'L\'e-mail est requis';

  @override
  String get l10nEnterValidEmail => 'Veuillez entrer un e-mail valide';

  @override
  String get l10nPassword => 'Mot de passe';

  @override
  String get l10nPasswordRequired => 'Le mot de passe est requis';

  @override
  String get l10nPasswordMinLength =>
      'Le mot de passe doit contenir au moins 6 caractères';

  @override
  String get l10nLogin => 'Connexion';

  @override
  String get l10nOr => 'ou';

  @override
  String get l10nDontHaveAccount => 'Vous n\'avez pas de compte ? ';

  @override
  String get l10nSignUp => 'S\'inscrire';

  @override
  String get l10nCreateAccount => 'Créer un compte';

  @override
  String get l10nSignUpToStartLearning =>
      'Inscrivez-vous pour commencer à apprendre';

  @override
  String get l10nFullName => 'Nom complet';

  @override
  String get l10nNameRequired => 'Le nom est requis';

  @override
  String get l10nConfirmPassword => 'Confirmer le mot de passe';

  @override
  String get l10nConfirmPasswordRequired =>
      'La confirmation du mot de passe est requise';

  @override
  String get l10nPasswordsDoNotMatch =>
      'Les mots de passe ne correspondent pas';

  @override
  String get l10nAlreadyHaveAccount => 'Vous avez déjà un compte ? ';

  @override
  String get l10nContinueWithGoogle => 'Continuer avec Google';

  @override
  String get l10nSelectLanguage => 'Sélectionner la langue';

  @override
  String get l10nNext => 'Suivant';

  @override
  String get l10nContinueWithApple => 'Continuer avec Apple';

  @override
  String get l10nLoginFailed => 'Échec de la connexion';

  @override
  String get l10nSignUpFailed => 'Échec de l\'inscription';

  @override
  String get l10nError => 'Erreur';

  @override
  String get appName => 'MemLingua';

  @override
  String get selectLanguageHint => 'Sélectionner';

  @override
  String get skipButton => 'Passer';

  @override
  String get myDeckListTitle => 'Mes paquets de mots';

  @override
  String get addDeckTitle => 'Ajouter un nouveau dossier';

  @override
  String get folderNameHint => 'Nom du dossier (ex. IELTS)';

  @override
  String get cancel => 'Annuler';

  @override
  String get create => 'Créer';

  @override
  String get emptyDecks =>
      'Aucun dossier ajouté pour le moment. Cliquez sur le bouton +.';

  @override
  String get noWordsInDeck =>
      'Aucun mot dans ce paquet pour le moment.\nVous pouvez en ajouter via le bouton ci-dessous.';

  @override
  String get addCard => 'Ajouter une carte';

  @override
  String get englishWord => 'Mot anglais';

  @override
  String get turkishMeaning => 'Signification turque';

  @override
  String get add => 'Ajouter';

  @override
  String get newCardTitle => 'Ajouter une nouvelle carte de mots';

  @override
  String get englishWordHint => 'ex. Apple';

  @override
  String get turkishMeaningHint => 'ex. Elma';

  @override
  String get homeMenu => 'Accueil';

  @override
  String get decksMenu => 'Paquets';

  @override
  String get settingsMenu => 'Paramètres';

  @override
  String get streakTitle => 'Série';

  @override
  String get learnedWordsTitle => 'Appris';

  @override
  String get dailyGoalTitle => 'Objectif quotidien';

  @override
  String get workspaceTitle => 'Espace de travail';

  @override
  String get myDeckSubtitle => 'Dossiers et cartes que vous avez créés';

  @override
  String get solveQuizTitle => 'Faire un quiz';

  @override
  String get solveQuizSubtitle => 'Testez ce que vous avez appris';

  @override
  String get comingSoon => 'Cette fonctionnalité arrive bientôt';

  @override
  String get streakDayLabel => 'jours de série';

  @override
  String get streakMotivation =>
      'L\'étude régulière améliore les compétences linguistiques 5 fois plus vite !';

  @override
  String get quizTitle => 'Faire un quiz';

  @override
  String get quizSubtitle => 'Le module de quiz se prépare...';

  @override
  String get quizComingSoon =>
      'Bientôt, vous pourrez tester\nles mots que vous avez appris ici !';

  @override
  String get myDecksTitle => 'Mes paquets de mots';

  @override
  String get createNewDeckTitle => 'Créer un nouveau paquet';

  @override
  String get deckNameLabel => 'Nom du paquet';

  @override
  String get deckNameHint => 'ex : Mots de voyage';

  @override
  String get deckDescriptionLabel => 'Description';

  @override
  String get deckDescriptionHint => 'Quel type de mots contient ce paquet ?';

  @override
  String get defaultDeckDescription => 'Paquet de mots personnalisé.';

  @override
  String get saveDeckButton => 'Enregistrer le paquet';

  @override
  String get newDeckButton => 'Nouveau paquet';

  @override
  String wordCountLabel(int count) {
    return '$count mots';
  }

  @override
  String get profileTitle => 'Profil et Statistiques';

  @override
  String get streakStatsTitle => 'Série quotidienne';

  @override
  String get learnedWordsStatsTitle => 'Mots appris';

  @override
  String get quizzesTakenStatsTitle => 'Quiz réalisés';

  @override
  String get accuracyStatsTitle => 'Taux de réussite';

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get preferencesSectionTitle => 'PRÉFÉRENCES';

  @override
  String get generalSectionTitle => 'GÉNÉRAL';

  @override
  String get notificationsSettingTitle => 'Rappels quotidiens';

  @override
  String get notificationsSettingSubtitle =>
      'Recevoir des notifications pour garder votre série';

  @override
  String get darkModeSettingTitle => 'Mode sombre';

  @override
  String get darkModeSettingSubtitle => 'Activer l\'apparence sombre';

  @override
  String get languageSettingTitle => 'Langue de l\'application';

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
