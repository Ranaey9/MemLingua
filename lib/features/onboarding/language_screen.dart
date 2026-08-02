import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:mem_lingua/l10n/app_localizations.dart';
// Giriş yap ekranına yönlendirme yapabilmek için ilgili ekranı içe aktarıyoruz
import 'package:mem_lingua/features/auth/presentation/screens/login_screen.dart';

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
                  // Kutunun dış çerçevesine hafif gri bir çizgi ekler
                  border: Border.all(color: Colors.grey.shade300),
                  // Kutunun köşelerini yumuşatarak modern bir kavis verir
                  borderRadius: BorderRadius.circular(16),
                  // Kutunun iç arka planına çok hafif bir gri tonu verir
                  color: Colors.grey.shade50,
                ),
                // Dropdown menünün kendi varsayılan alt çizgisini gizleyerek tasarımı temiz tutar
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<Locale>(
                    // Açılır menü açıldığında seçeneklerin listelendiği kutunun arka plan rengini temaya uygun yumuşak bir tona ayarlar
                    dropdownColor: Colors.white,
                    // Menü açıldığında kutunun köşelerinin yumuşak görünmesini sağlar
                    borderRadius: BorderRadius.circular(16),
                    // Seçilen dilin kutu içinde görünmesini sağlar
                    value: selectedLang,
                    // Henüz seçim yapılmadıysa kutunun içinde görünen silik "Seç" yazısını ayarlar
                    hint: Text(
                      l10n.selectLanguageHint,
                      style: TextStyle(
                        color: Colors.grey.shade400,
                        fontSize: 16,
                      ),
                    ),
                    // Kutunun yatayda tüm alanı kaplamasını sağlar
                    isExpanded: true,
                    // Sağ tarafta görünen aşağı ok ikonunun rengini tema rengi yapar
                    icon: Icon(Icons.keyboard_arrow_down, color: primaryColor),
                    // Projede desteklenen tüm dilleri döngüye sokarak menü elemanlarına dönüştürür
                    items: AppLocalizations.supportedLocales.map((
                      Locale locale,
                    ) {
                      String languageName = _getLanguageName(
                        locale.languageCode,
                      );
                      return DropdownMenuItem<Locale>(
                        value: locale,
                        // Açılır listedeki her bir dil satırının tasarımını ve metin stilini belirler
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
                      ref.read(selectedLanguageProvider.notifier).state =
                          newLocale;
                    },
                  ),
                ),
              ),
              
              // Ortadaki kutu ile alttaki buton arasında esnek boşluk bırakır
              const Spacer(),
              
              // En altta yer alan, dil seçilene kadar pasif duran "Geç" butonu
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: selectedLang == null
                      ? null // Eğer dil seçilmediyse buton tıklanamaz (pasif) olur
                      : () {
                          // Kullanıcı dil seçip "Geç" butonuna bastığında LoginScreen sayfasına yönlendirir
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
                    l10n.skipButton, // l10n dosyasından gelen "Geç" yazısı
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

  // Sistem dil kodlarını (tr, en vb.) ekranda gösterilecek okunabilir isimlere çeviren yardımcı metot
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