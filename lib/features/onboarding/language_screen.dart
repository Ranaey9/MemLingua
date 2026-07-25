import 'package:flutter/material.dart';
import 'dart:ui' as ui;

import 'package:mem_lingua/l10n/app_localizations.dart'; // Cihazın ana dilini algılamak için gerekli

class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  // Başlangıçta boş veya en bırakıyoruz, initState içinde sistem diline göre dolacak
  String _selectedLanguageCode = 'en';

  final List<Map<String, String>> _languages = [
    {'code': 'en', 'name': 'English (en) - Default'},
    {'code': 'tr', 'name': 'Türkçe (tr)'},
    {'code': 'es', 'name': 'Español (es)'},
    {'code': 'fr', 'name': 'Français (fr)'},
    {'code': 'zh', 'name': '中文 (zh)'},
    {'code': 'hi', 'name': 'हिन्दी (hi)'},
    {'code': 'ar', 'name': 'العربية (ar)'},
    {'code': 'ru', 'name': 'Русский (ru)'},
    {'code': 'pt', 'name': 'Português (pt)'},
    {'code': 'bn', 'name': 'বাংলা (bn)'},
  ];

  @override
  void initState() {
    super.initState();
    _detectDeviceLanguage();
  }

  // Cihazın sistem dilini algılayıp uygun dili seçen fonksiyon
  void _detectDeviceLanguage() {
    // Telefonun kendi ana dil kodunu çek (Örn: 'tr', 'es', 'de')
    final String deviceLangCode = ui.PlatformDispatcher.instance.locale.languageCode;

    // Sistem dili bizim eklediğimiz diller listesinde var mı?
    final bool isSupported = _languages.any((lang) => lang['code'] == deviceLangCode);

    // Eğer varsa onu seç, desteklemiyorsak 'en' (İngilizce) kalsın
    setState(() {
      _selectedLanguageCode = isSupported ? deviceLangCode : 'en';
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 60),
              
              // ÜST: UYGULAMA İKONU
              Center(
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: const Color(0xFF6C5CE7),
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF6C5CE7).withValues(alpha: 0.3),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Center(
                    child: SizedBox(
                      width: 80,
                      height: 80,
                      child: Image.asset(
                        'assets/app_icon.png',
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 60),

              // ORTA: OTOMATİK DİLE GÖRE AYARLANAN KUTU
              Text(
                l10n?.l10nSelectLanguage ?? 'Select Language',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: Colors.grey.shade300, width: 1.5),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.02),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _selectedLanguageCode,
                    isExpanded: true,
                    icon: const Icon(Icons.keyboard_arrow_down_rounded, color: Color(0xFF6C5CE7), size: 28),
                    items: _languages.map((lang) {
                      return DropdownMenuItem<String>(
                        value: lang['code'],
                        child: Text(
                          lang['name']!,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.black87,
                          ),
                        ),
                      );
                    }).toList(),
                    onChanged: (String? newValue) {
                      if (newValue != null) {
                        setState(() {
                          _selectedLanguageCode = newValue;
                        });
                      }
                    },
                  ),
                ),
              ),

              const Spacer(),

              // ALT: İLERİ BUTONU
              ElevatedButton(
                onPressed: () {
                  // Seçilen dil kodu _selectedLanguageCode değişkeninde tutuluyor.
                  // Burada uygulamaya dili uygulamak için Provider/Riverpod tetiklenecek.
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6C5CE7),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  l10n?.l10nNext ?? 'Next',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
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
}