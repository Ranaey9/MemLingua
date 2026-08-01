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
  String get skipButton => 'Skip';
}
