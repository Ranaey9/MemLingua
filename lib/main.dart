import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'l10n/app_localizations.dart';
import 'core/constants/app_theme.dart';
import 'features/onboarding/language_screen.dart';
import 'features/auth/presentation/screens/home_screen.dart';
import 'features/auth/auth_controller.dart';

/// Uygulama genelinde dil değişikliklerini yöneten Notifier
class LocaleNotifier extends Notifier<Locale> {
  @override
  Locale build() {
    return const Locale('tr');
  }

  void changeLocale(String languageCode) {
    state = Locale(languageCode);
  }
}

final localeProvider = NotifierProvider<LocaleNotifier, Locale>(() {
  return LocaleNotifier();
});

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentLocale = ref.watch(localeProvider);

    return MaterialApp(
      title: 'MemLingua',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      locale: currentLocale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: const AuthGate(),
    );
  }
}

/// Kullanıcının giriş durumuna göre doğru ekrana yönlendiren kapı
class AuthGate extends ConsumerWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authStream = ref.watch(authStateChangesProvider);

    return authStream.when(
      data: (user) {
        if (user != null) {
          // Kullanıcı giriş yapmış → Ana sayfaya
          return const HomeScreen();
        }
        // Giriş yapılmamış → Dil seçimi/Giriş ekranına
        return const WelcomeLanguageScreen();
      },
      loading: () => const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      ),
      error: (error, stack) => const WelcomeLanguageScreen(),
    );
  }
}
