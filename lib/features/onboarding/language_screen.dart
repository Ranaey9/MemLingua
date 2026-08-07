import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:mem_lingua/l10n/app_localizations.dart';
import 'package:mem_lingua/features/auth/presentation/screens/login_screen.dart';
import 'package:mem_lingua/main.dart';

// Seçilen dil bilgisini uygulama genelinde saklayan ve takip eden Riverpod sağlayıcısı (Provider)
final selectedLanguageProvider = StateProvider<Locale?>((ref) => null);

// Dil seçimi ve karşılama ekranını oluşturan ana bileşen sınıfı
class WelcomeLanguageScreen extends ConsumerWidget {
  const WelcomeLanguageScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Kullanıcının o an seçtiği dili provider'dan okuyoruz
    final selectedLang = ref.watch(selectedLanguageProvider);

    // Çeviri (l10n) metinlerine erişim sağlamak için nesne tanımlıyoruz
    final l10n = AppLocalizations.of(context)!;

    // Uygulamanın ana tema rengini dinamik olarak alıyoruz
    final primaryColor = Theme.of(context).primaryColor;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
          child: Column(
            children: [
              const SizedBox(height: 20),

              // Üst kısımda yer alan MemLingua uygulama logosu
              Center(
                child: Image.asset(
                  'assets/app_icon.png',
                  height: 80,
                  width: 80,
                ),
              ),
              const SizedBox(height: 8),

              // Logonun hemen altında l10n destekli uygulama adı yazısı
              Center(
                child: Text(
                  l10n.appName,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: primaryColor,
                  ),
                ),
              ),
              const SizedBox(height: 40),

              // Açılır menü listesinin (Dropdown) arka planını, köşelerini ve stilini özelleştiren sarmalayıcı kutu
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.grey.shade50,
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<Locale>(
                    dropdownColor: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    value: selectedLang,
                    hint: Text(
                      l10n.selectLanguageHint,
                      style: TextStyle(
                        color: Colors.grey.shade400,
                        fontSize: 16,
                      ),
                    ),
                    isExpanded: true,
                    icon: Icon(Icons.keyboard_arrow_down, color: primaryColor),
                    items: AppLocalizations.supportedLocales.map((
                      Locale locale,
                    ) {
                      String languageName = _getLanguageName(
                        locale.languageCode,
                      );
                      return DropdownMenuItem<Locale>(
                        value: locale,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: Text(
                            languageName,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                    // Kullanıcı listeden yeni bir dil seçtiğinde state'i güncelleyen fonksiyon
                    onChanged: (Locale? newLocale) {
                      // 1. Dropdown kendi seçim state'ini günceller
                      ref.read(selectedLanguageProvider.notifier).state =
                          newLocale;

                      // 2. İstersen uygulamanın genel dilini burada anında güncelleyebilirsin:
                      if (newLocale != null) {
                        ref
                            .read(localeProvider.notifier)
                            .changeLocale(newLocale.languageCode);
                      }
                    },
                  ),
                ),
              ),

              const Spacer(),

              // En altta yer alan, dil seçilene kadar pasif duran buton
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: selectedLang == null
                      ? null // Eğer dil seçilmediyse buton tıklanamaz (pasif) olur
                      : () {
                          // Kullanıcı dil seçip butona bastığında LoginScreen sayfasına yönlendirir
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const LoginScreen(),
                            ),
                          );
                        },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    disabledBackgroundColor: Colors.grey.shade200,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    l10n.skipButton,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  String _getLanguageName(String code) {
    switch (code) {
      case 'tr':
        return 'Türkçe';
      case 'en':
        return 'English';
      case 'es':
        return 'Español';
      case 'fr':
        return 'Français';
      case 'de':
        return 'Deutsch';
      case 'ar':
        return 'العربية';
      case 'ru':
        return 'Русский';
      case 'zh':
        return '中文';
      case 'pt':
        return 'Português';
      case 'hi':
        return 'हिन्दी';
      case 'bn':
        return 'বাংলা';
      default:
        return code.toUpperCase();
    }
  }
}
