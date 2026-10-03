// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get l10nSmartestWayToLearn => 'Самый умный способ учить слова';

  @override
  String get l10nEmail => 'Эл. почта';

  @override
  String get l10nEmailRequired => 'Эл. почта обязательна';

  @override
  String get l10nEnterValidEmail =>
      'Пожалуйста, введите действительный адрес эл. почты';

  @override
  String get l10nPassword => 'Пароль';

  @override
  String get l10nPasswordRequired => 'Пароль обязателен';

  @override
  String get l10nPasswordMinLength =>
      'Пароль должен состоять не менее чем из 6 символов';

  @override
  String get l10nLogin => 'Войти';

  @override
  String get l10nOr => 'или';

  @override
  String get l10nDontHaveAccount => 'Нет аккаунта? ';

  @override
  String get l10nSignUp => 'Зарегистрироваться';

  @override
  String get l10nCreateAccount => 'Создать аккаунт';

  @override
  String get l10nSignUpToStartLearning =>
      'Зарегистрируйтесь, чтобы начать учиться';

  @override
  String get l10nFullName => 'Полное имя';

  @override
  String get l10nNameRequired => 'Имя обязательно';

  @override
  String get l10nConfirmPassword => 'Подтвердите пароль';

  @override
  String get l10nConfirmPasswordRequired => 'Необходимо подтвердить пароль';

  @override
  String get l10nPasswordsDoNotMatch => 'Пароли не совпадают';

  @override
  String get l10nAlreadyHaveAccount => 'Уже есть аккаунт? ';

  @override
  String get l10nContinueWithGoogle => 'Продолжить с Google';

  @override
  String get l10nSelectLanguage => 'Выберите язык';

  @override
  String get l10nNext => 'Далее';

  @override
  String get l10nContinueWithApple => 'Продолжить с Apple';

  @override
  String get l10nLoginFailed => 'Ошибка входа';

  @override
  String get l10nSignUpFailed => 'Ошибка регистрации';

  @override
  String get l10nError => 'Ошибка';

  @override
  String get appName => 'MemLingua';

  @override
  String get selectLanguageHint => 'Select';

  @override
  String get skipButton => 'Пропустить';

  @override
  String get myDeckListTitle => 'Мои колоды слов';

  @override
  String get addDeckTitle => 'Добавить новую папку';

  @override
  String get folderNameHint => 'Имя папки (например, IELTS)';

  @override
  String get cancel => 'Отмена';

  @override
  String get create => 'Создать';

  @override
  String get emptyDecks => 'Папки еще не добавлены. Нажмите кнопку +.';

  @override
  String get noWordsInDeck =>
      'В этой колоде пока нет слов.\nВы можете добавить их с помощью кнопки ниже.';

  @override
  String get addCard => 'Добавить карточку';

  @override
  String get englishWord => 'Английское слово';

  @override
  String get turkishMeaning => 'Турецкое значение';

  @override
  String get add => 'Добавить';

  @override
  String get newCardTitle => 'Добавить новую карточку слова';

  @override
  String get englishWordHint => 'например: Apple';

  @override
  String get turkishMeaningHint => 'например: Elma';

  @override
  String get homeMenu => 'Главная';

  @override
  String get decksMenu => 'Колоды';

  @override
  String get settingsMenu => 'Настройки';

  @override
  String get streakTitle => 'Серия дней';

  @override
  String get learnedWordsTitle => 'Изучено';

  @override
  String get dailyGoalTitle => 'Дневная цель';

  @override
  String get workspaceTitle => 'Рабочее пространство';

  @override
  String get myDeckSubtitle => 'Созданные папки и карточки';

  @override
  String get solveQuizTitle => 'Пройти тест';

  @override
  String get solveQuizSubtitle => 'Проверьте то, чему вы научились';

  @override
  String get comingSoon => 'Эта функция скоро появится';

  @override
  String get streakDayLabel => 'день подряд';

  @override
  String get streakMotivation =>
      'Регулярное обучение ускоряет языковые навыки в 5 раз!';

  @override
  String get quizTitle => 'Пройти тест';

  @override
  String get quizSubtitle => 'Модуль викторины готовится...';

  @override
  String get quizComingSoon =>
      'Совсем скоро вы сможете протестировать\nизученные здесь слова!';

  @override
  String get myDecksTitle => 'Мои колоды слов';

  @override
  String get createNewDeckTitle => 'Создать новую колоду';

  @override
  String get deckNameLabel => 'Название колоды';

  @override
  String get deckNameHint => 'напр., Слова для путешествий';

  @override
  String get deckDescriptionLabel => 'Описание';

  @override
  String get deckDescriptionHint => 'Какие слова находятся в этой колоде?';

  @override
  String get defaultDeckDescription => 'Пользовательская колода слов.';

  @override
  String get saveDeckButton => 'Сохранить колоду';

  @override
  String get newDeckButton => 'Новая колода';

  @override
  String wordCountLabel(int count) {
    return '$count слов';
  }

  @override
  String get profileTitle => 'Профиль и статистика';

  @override
  String get streakStatsTitle => 'Ежедневная серия';

  @override
  String get learnedWordsStatsTitle => 'Изученные слова';

  @override
  String get quizzesTakenStatsTitle => 'Пройденные тесты';

  @override
  String get accuracyStatsTitle => 'Точность';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get preferencesSectionTitle => 'ПРЕДПОЧТЕНИЯ';

  @override
  String get generalSectionTitle => 'ОБЩЕЕ';

  @override
  String get notificationsSettingTitle => 'Ежедневные напоминания';

  @override
  String get notificationsSettingSubtitle => 'Уведомления для сохранения серии';

  @override
  String get darkModeSettingTitle => 'Темная тема';

  @override
  String get darkModeSettingSubtitle => 'Включить темный режим';

  @override
  String get languageSettingTitle => 'Язык приложения';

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
