// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get l10nSmartestWayToLearn => '最聪明的背单词方式';

  @override
  String get l10nEmail => '电子邮箱';

  @override
  String get l10nEmailRequired => '邮箱不能为空';

  @override
  String get l10nEnterValidEmail => '请输入有效的电子邮箱';

  @override
  String get l10nPassword => '密码';

  @override
  String get l10nPasswordRequired => '密码不能为空';

  @override
  String get l10nPasswordMinLength => '密码长度不能少于6位';

  @override
  String get l10nLogin => '登录';

  @override
  String get l10nOr => '或';

  @override
  String get l10nDontHaveAccount => '还没有账号？ ';

  @override
  String get l10nSignUp => '注册';

  @override
  String get l10nCreateAccount => '创建账号';

  @override
  String get l10nSignUpToStartLearning => '注册以开始学习';

  @override
  String get l10nFullName => '全名';

  @override
  String get l10nNameRequired => '姓名不能为空';

  @override
  String get l10nConfirmPassword => '确认密码';

  @override
  String get l10nConfirmPasswordRequired => '确认密码不能为空';

  @override
  String get l10nPasswordsDoNotMatch => '两次输入的密码不一致';

  @override
  String get l10nAlreadyHaveAccount => '已有账号？ ';

  @override
  String get l10nContinueWithGoogle => '使用 Google 继续';

  @override
  String get l10nSelectLanguage => '选择语言';

  @override
  String get l10nNext => '下一步';

  @override
  String get l10nContinueWithApple => '使用 Apple 继续';

  @override
  String get l10nLoginFailed => '登录失败';

  @override
  String get l10nSignUpFailed => '注册失败';

  @override
  String get l10nError => '错误';

  @override
  String get appName => 'MemLingua';

  @override
  String get selectLanguageHint => '选择';

  @override
  String get skipButton => '跳过';

  @override
  String get myDeckListTitle => '我的单词卡组';

  @override
  String get addDeckTitle => '添加新文件夹';

  @override
  String get folderNameHint => '文件夹名称 (例如 IELTS)';

  @override
  String get cancel => '取消';

  @override
  String get create => '创建';

  @override
  String get emptyDecks => '尚未添加文件夹。请点击 + 按钮。';

  @override
  String get noWordsInDeck => '此卡组中暂无单词。\n您可以使用下方的按钮添加。';

  @override
  String get addCard => '添加卡片';

  @override
  String get englishWord => '英文单词';

  @override
  String get turkishMeaning => '土耳其语释义';

  @override
  String get add => '添加';

  @override
  String get newCardTitle => '添加新单词卡片';

  @override
  String get englishWordHint => '例如: Apple';

  @override
  String get turkishMeaningHint => '例如: Elma';

  @override
  String get homeMenu => '首页';

  @override
  String get decksMenu => '卡组';

  @override
  String get settingsMenu => '设置';

  @override
  String get streakTitle => '连续打卡';

  @override
  String get learnedWordsTitle => '已掌握';

  @override
  String get dailyGoalTitle => '每日目标';

  @override
  String get workspaceTitle => '工作区';

  @override
  String get myDeckSubtitle => '你创建的文件夹和卡片';

  @override
  String get solveQuizTitle => '参加测验';

  @override
  String get solveQuizSubtitle => '测试你学到的内容';

  @override
  String get comingSoon => '此功能即将推出';

  @override
  String get streakDayLabel => '天连续打卡';

  @override
  String get streakMotivation => '坚持学习能使语言能力提升速度加快5倍！';

  @override
  String get quizTitle => '参加测验';

  @override
  String get quizSubtitle => '测验模块正在准备中...';

  @override
  String get quizComingSoon => '很快你就可以在这里测试\n你学过的主题词汇了！';

  @override
  String get myDecksTitle => '我的词库';

  @override
  String get createNewDeckTitle => '创建新词库';

  @override
  String get deckNameLabel => '词库名称';

  @override
  String get deckNameHint => '例如：旅行词汇';

  @override
  String get deckDescriptionLabel => '描述';

  @override
  String get deckDescriptionHint => '这个词库里有什么样的单词？';

  @override
  String get defaultDeckDescription => '自定义创建的词库。';

  @override
  String get saveDeckButton => '保存词库';

  @override
  String get newDeckButton => '新词库';

  @override
  String wordCountLabel(int count) {
    return '$count 个单词';
  }

  @override
  String get profileTitle => '个人资料与统计';

  @override
  String get streakStatsTitle => '每日连续';

  @override
  String get learnedWordsStatsTitle => '已学单词';

  @override
  String get quizzesTakenStatsTitle => '完成测验';

  @override
  String get accuracyStatsTitle => '正确率';

  @override
  String get settingsTitle => '设置';

  @override
  String get preferencesSectionTitle => '偏好设置';

  @override
  String get generalSectionTitle => '通用';

  @override
  String get notificationsSettingTitle => '每日提醒';

  @override
  String get notificationsSettingSubtitle => '接收通知以保持连续记录';

  @override
  String get darkModeSettingTitle => '深色模式';

  @override
  String get darkModeSettingSubtitle => '启用深色外观';

  @override
  String get languageSettingTitle => '应用语言';
}
