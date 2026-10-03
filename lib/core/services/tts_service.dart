import 'package:flutter_tts/flutter_tts.dart';

/// Metin-konuşma (Text-to-Speech) servis sınıfı
/// Kelime kartlarındaki sözcükleri sesli okumak için kullanılır
class TtsService {
  static final TtsService _instance = TtsService._internal();
  final FlutterTts _flutterTts = FlutterTts();
  bool _isInitialized = false;

  factory TtsService() => _instance;
  TtsService._internal();

  /// TTS motorunu başlatır ve varsayılan ayarları uygular
  Future<void> initialize() async {
    if (_isInitialized) return;

    await _flutterTts.setLanguage('en-US');
    await _flutterTts.setSpeechRate(0.45);
    await _flutterTts.setVolume(1.0);
    await _flutterTts.setPitch(1.0);

    _isInitialized = true;
  }

  /// Verilen metni sesli okur
  Future<void> speak(String text, {String language = 'en-US'}) async {
    if (!_isInitialized) await initialize();
    await _flutterTts.setLanguage(language);
    await _flutterTts.speak(text);
  }

  /// Seslendirmeyi durdurur
  Future<void> stop() async {
    await _flutterTts.stop();
  }

  /// Konuşma hızını ayarlar (0.0 - 1.0)
  Future<void> setSpeechRate(double rate) async {
    await _flutterTts.setSpeechRate(rate);
  }

  /// Belirli bir dil destekleniyor mu kontrol eder
  Future<bool> isLanguageAvailable(String language) async {
    final result = await _flutterTts.isLanguageAvailable(language);
    return result == 1 || result == true;
  }

  /// Servisi temizler
  Future<void> dispose() async {
    await _flutterTts.stop();
  }
}
