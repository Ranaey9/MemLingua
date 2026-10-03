// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get l10nSmartestWayToLearn =>
      'La forma más inteligente de aprender palabras';

  @override
  String get l10nEmail => 'Correo electrónico';

  @override
  String get l10nEmailRequired => 'El correo electrónico es obligatorio';

  @override
  String get l10nEnterValidEmail =>
      'Por favor, introduce un correo electrónico válido';

  @override
  String get l10nPassword => 'Contraseña';

  @override
  String get l10nPasswordRequired => 'La contraseña es obligatoria';

  @override
  String get l10nPasswordMinLength =>
      'La contraseña debe tener al menos 6 caracteres';

  @override
  String get l10nLogin => 'Iniciar sesión';

  @override
  String get l10nOr => 'o';

  @override
  String get l10nDontHaveAccount => '¿No tienes una cuenta? ';

  @override
  String get l10nSignUp => 'Registrarse';

  @override
  String get l10nCreateAccount => 'Crear cuenta';

  @override
  String get l10nSignUpToStartLearning => 'Regístrate para empezar a aprender';

  @override
  String get l10nFullName => 'Nombre completo';

  @override
  String get l10nNameRequired => 'El nombre es obligatorio';

  @override
  String get l10nConfirmPassword => 'Confirmar contraseña';

  @override
  String get l10nConfirmPasswordRequired =>
      'Confirmar contraseña es obligatorio';

  @override
  String get l10nPasswordsDoNotMatch => 'Las contraseñas no coinciden';

  @override
  String get l10nAlreadyHaveAccount => '¿Ya tienes una cuenta? ';

  @override
  String get l10nContinueWithGoogle => 'Continuar con Google';

  @override
  String get l10nSelectLanguage => 'Seleccionar idioma';

  @override
  String get l10nNext => 'Siguiente';

  @override
  String get l10nContinueWithApple => 'Continuar con Apple';

  @override
  String get l10nLoginFailed => 'Error al iniciar sesión';

  @override
  String get l10nSignUpFailed => 'Error en el registro';

  @override
  String get l10nError => 'Error';

  @override
  String get appName => 'MemLingua';

  @override
  String get selectLanguageHint => 'Seleccionar';

  @override
  String get skipButton => 'Omitir';

  @override
  String get myDeckListTitle => 'Mis mazos de palabras';

  @override
  String get addDeckTitle => 'Añadir nueva carpeta';

  @override
  String get folderNameHint => 'Nombre de carpeta (ej. IELTS)';

  @override
  String get cancel => 'Cancelar';

  @override
  String get create => 'Crear';

  @override
  String get emptyDecks =>
      'Aún no hay carpetas añadidas. Haz clic en el botón +.';

  @override
  String get noWordsInDeck =>
      'Aún no hay palabras en este mazo.\nPuedes añadirlas usando el botón de abajo.';

  @override
  String get addCard => 'Añadir tarjeta';

  @override
  String get englishWord => 'Palabra en inglés';

  @override
  String get turkishMeaning => 'Significado en turco';

  @override
  String get add => 'Añadir';

  @override
  String get newCardTitle => 'Añadir nueva tarjeta de palabras';

  @override
  String get englishWordHint => 'ej. Apple';

  @override
  String get turkishMeaningHint => 'ej. Elma';

  @override
  String get homeMenu => 'Inicio';

  @override
  String get decksMenu => 'Mazos';

  @override
  String get settingsMenu => 'Ajustes';

  @override
  String get streakTitle => 'Racha';

  @override
  String get learnedWordsTitle => 'Aprendidas';

  @override
  String get dailyGoalTitle => 'Meta diaria';

  @override
  String get workspaceTitle => 'Espacio de trabajo';

  @override
  String get myDeckSubtitle => 'Carpetas y tarjetas que has creado';

  @override
  String get solveQuizTitle => 'Hacer un cuestionario';

  @override
  String get solveQuizSubtitle => 'Prueba lo que has aprendido';

  @override
  String get comingSoon => 'Esta función estará disponible pronto';

  @override
  String get streakDayLabel => 'días de racha';

  @override
  String get streakMotivation =>
      '¡El estudio constante mejora las habilidades lingüísticas 5 veces más rápido!';

  @override
  String get quizTitle => 'Hacer un cuestionario';

  @override
  String get quizSubtitle => 'El módulo de cuestionarios se está preparando...';

  @override
  String get quizComingSoon =>
      '¡Muy pronto podrás probar\nlas palabras que has aprendido aquí!';

  @override
  String get myDecksTitle => 'Mis mazos de palabras';

  @override
  String get createNewDeckTitle => 'Crear nuevo mazo';

  @override
  String get deckNameLabel => 'Nombre del mazo';

  @override
  String get deckNameHint => 'ej. Palabras de viaje';

  @override
  String get deckDescriptionLabel => 'Descripción';

  @override
  String get deckDescriptionHint => '¿Qué tipo de palabras hay en este mazo?';

  @override
  String get defaultDeckDescription => 'Mazo de palabras personalizado.';

  @override
  String get saveDeckButton => 'Guardar mazo';

  @override
  String get newDeckButton => 'Nuevo mazo';

  @override
  String wordCountLabel(int count) {
    return '$count palabras';
  }

  @override
  String get profileTitle => 'Perfil y Estadísticas';

  @override
  String get streakStatsTitle => 'Racha diaria';

  @override
  String get learnedWordsStatsTitle => 'Palabras aprendidas';

  @override
  String get quizzesTakenStatsTitle => 'Cuestionarios realizados';

  @override
  String get accuracyStatsTitle => 'Tasa de acierto';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get preferencesSectionTitle => 'PREFERENCIAS';

  @override
  String get generalSectionTitle => 'GENERAL';

  @override
  String get notificationsSettingTitle => 'Recordatorios diarios';

  @override
  String get notificationsSettingSubtitle =>
      'Recibir avisos para mantener tu racha';

  @override
  String get darkModeSettingTitle => 'Modo oscuro';

  @override
  String get darkModeSettingSubtitle => 'Activar apariencia oscura';

  @override
  String get languageSettingTitle => 'Idioma de la aplicación';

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
