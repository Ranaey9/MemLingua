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
  String get l10nEmailRequired => 'Требуется указать эл. почту';

  @override
  String get l10nEnterValidEmail =>
      'Пожалуйста, введите действительный адрес эл. почты';

  @override
  String get l10nPassword => 'Пароль';

  @override
  String get l10nPasswordRequired => 'Требуется ввести пароль';

  @override
  String get l10nPasswordMinLength =>
      'Пароль должен содержать не менее 6 символов';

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
      'Зарегистрируйтесь, чтобы начать обучение';

  @override
  String get l10nFullName => 'ФИО';

  @override
  String get l10nNameRequired => 'Требуется ввести имя';

  @override
  String get l10nConfirmPassword => 'Подтвердите пароль';

  @override
  String get l10nConfirmPasswordRequired => 'Требуется подтверждение пароля';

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
  String get selectLanguageHint => 'Выбрать';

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
}
