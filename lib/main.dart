import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart'; // 1. Firebase kütüphanesini içe aktar
import 'l10n/app_localizations.dart';
import 'features/onboarding/language_screen.dart';

// Güvenli Dil Yönetim Sınıfı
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
  // 2. Fonksiyonu async yapıyoruz
  WidgetsFlutterBinding.ensureInitialized(); // 3. Flutter altyapısını bağlıyoruz
  await Firebase.initializeApp(); // 4. Firebase'i başlatıyoruz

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
      locale: currentLocale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: const WelcomeLanguageScreen(),
    );
  }
}
