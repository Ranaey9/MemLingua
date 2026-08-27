import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mem_lingua/l10n/app_localizations.dart';

/// ===========================================================================
/// QUIZ SORU MODELİ (QUIZ QUESTION MODEL)
/// ===========================================================================
class QuizQuestion {
  final String questionText; // Sorulan kelime veya cümle (Örn: "Apple")
  final List<String> options; // 4 şıklı cevap seçenekleri
  final int
  correctOptionIndex; // Doğru cevabın listedeki index numarası (0-3 arası)

  QuizQuestion({
    required this.questionText,
    required this.options,
    required this.correctOptionIndex,
  });
}

/// ===========================================================================
/// İNTERAKTİF QUIZ EKRANI (INTERACTIVE QUIZ SCREEN)
/// ===========================================================================
class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentQuestionIndex = 0; // O anki soru indexi
  int _score = 0; // Toplam doğru sayısı
  int? _selectedOptionIndex; // Kullanıcının tıkladığı şık
  bool _isAnswered = false; // Soru cevaplandı mı kontrolü

  // Örnek Quiz Soru Havuzu (Daha sonra veritabanından dinamik çekilebilir)
  final List<QuizQuestion> _questions = [
    QuizQuestion(
      questionText: 'Apple',
      options: ['Elma', 'Armut', 'Kitap', 'Masa'],
      correctOptionIndex: 0,
    ),
    QuizQuestion(
      questionText: 'Book',
      options: ['Kalem', 'Defter', 'Kitap', 'Bilgisayar'],
      correctOptionIndex: 2,
    ),
  ];

  /// Şık seçildiğinde çalışacak kontrol mekanizması
  void _answerQuestion(int selectedIndex) {
    if (_isAnswered) return; // Zaten cevaplandıysa tekrar tıklanamaz

    setState(() {
      _selectedOptionIndex = selectedIndex;
      _isAnswered = true;

      if (selectedIndex ==
          _questions[_currentQuestionIndex].correctOptionIndex) {
        _score++; // Doğru bilindiyse puanı artır
      }
    });
  }

  /// Sonraki soruya geçiş veya testi tamamlama
  void _nextQuestion() {
    setState(() {
      _isAnswered = false;
      _selectedOptionIndex = null;

      if (_currentQuestionIndex < _questions.length - 1) {
        _currentQuestionIndex++;
      } else {
        _showResultDialog(); // Test bitti, sonuç ekranını göster
      }
    });
  }

  /// Test bittiğinde gösterilecek sonuç popup'ı
  void _showResultDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Text(
          'Tebrikler! 🎉',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
        content: Text(
          'Testi başarıyla tamamladın.\nToplam Puanın: $_score / ${_questions.length}',
          style: GoogleFonts.poppins(),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Dialogu kapat
              Navigator.pop(context); // Quiz ekranından ana sayfaya dön
            },
            child: Text(
              'Ana Sayfaya Dön',
              style: TextStyle(color: Color(0xFF6C5CE7)),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = const Color(0xFF6C5CE7);
    final l10n = AppLocalizations.of(context)!;
    final currentQ = _questions[_currentQuestionIndex];

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text(
          '${l10n.quizTitle} (${_currentQuestionIndex + 1}/${_questions.length})',
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.black87),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // İlerleme Çubuğu
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: (_currentQuestionIndex + 1) / _questions.length,
                backgroundColor: Colors.grey.shade200,
                valueColor: AlwaysStoppedAnimation<Color>(primaryColor),
                minHeight: 8,
              ),
            ),
            const SizedBox(height: 40),

            // Soru Kartı
            Container(
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: Colors.grey.shade200),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.02),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Text(
                    'Bu kelimenin anlamı nedir?',
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      color: Colors.grey[500],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    currentQ.questionText,
                    style: GoogleFonts.poppins(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // Şıklar Listesi
            Expanded(
              child: ListView.builder(
                itemCount: currentQ.options.length,
                itemBuilder: (context, index) {
                  final optionText = currentQ.options[index];

                  // Renk Durum Mantığı (Doğru: Yeşil, Yanlış: Kırmızı, Normal: Beyaz)
                  Color borderColor = Colors.grey.shade200;
                  Color bgColor = Colors.white;
                  TextStyle textStyle = GoogleFonts.poppins(
                    fontSize: 15,
                    color: Colors.black87,
                    fontWeight: FontWeight.w500,
                  );

                  if (_isAnswered) {
                    if (index == currentQ.correctOptionIndex) {
                      bgColor = Colors.green.shade50;
                      borderColor = Colors.green;
                      textStyle = GoogleFonts.poppins(
                        fontSize: 15,
                        color: Colors.green.shade700,
                        fontWeight: FontWeight.bold,
                      );
                    } else if (index == _selectedOptionIndex) {
                      bgColor = Colors.red.shade50;
                      borderColor = Colors.red;
                      textStyle = GoogleFonts.poppins(
                        fontSize: 15,
                        color: Colors.red.shade700,
                        fontWeight: FontWeight.bold,
                      );
                    }
                  }

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: InkWell(
                      onTap: () => _answerQuestion(index),
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 16,
                        ),
                        decoration: BoxDecoration(
                          color: bgColor,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: borderColor, width: 1.5),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(optionText, style: textStyle),
                            if (_isAnswered &&
                                index == currentQ.correctOptionIndex)
                              const Icon(
                                Icons.check_circle_rounded,
                                color: Colors.green,
                              )
                            else if (_isAnswered &&
                                index == _selectedOptionIndex &&
                                index != currentQ.correctOptionIndex)
                              const Icon(
                                Icons.cancel_rounded,
                                color: Colors.red,
                              ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            // Sonraki Soru Butonu (Sadece cevap verildikten sonra aktifleşir/görünür)
            if (_isAnswered) ...[
              ElevatedButton(
                onPressed: _nextQuestion,
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  _currentQuestionIndex < _questions.length - 1
                      ? 'Sonraki Soru'
                      : 'Testi Tamamla',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 10),
            ],
          ],
        ),
      ),
    );
  }
}
