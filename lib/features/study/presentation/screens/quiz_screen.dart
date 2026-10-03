import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mem_lingua/core/constants/app_colors.dart';
import 'package:mem_lingua/features/decks/data/deck_providers.dart';
import 'package:mem_lingua/features/decks/domain/flashcard_model.dart';
import 'package:mem_lingua/l10n/app_localizations.dart';

/// ===========================================================================
/// QUIZ SORU MODELİ
/// ===========================================================================
class QuizQuestion {
  final String questionText;
  final List<String> options;
  final int correctOptionIndex;

  QuizQuestion({
    required this.questionText,
    required this.options,
    required this.correctOptionIndex,
  });
}

/// ===========================================================================
/// İNTERAKTİF QUIZ EKRANI
/// ===========================================================================
class QuizScreen extends ConsumerStatefulWidget {
  const QuizScreen({super.key});

  @override
  ConsumerState<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends ConsumerState<QuizScreen>
    with SingleTickerProviderStateMixin {
  int _currentQuestionIndex = 0;
  int _score = 0;
  int? _selectedOptionIndex;
  bool _isAnswered = false;
  bool _isLoading = true;
  List<QuizQuestion> _questions = [];
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _loadQuestions();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _loadQuestions() async {
    final repo = ref.read(deckRepositoryProvider);
    final allCards = await repo.getAllDueCards();

    // Yeterli kart yoksa tüm kartları al
    List<Flashcard> cards = allCards;
    if (cards.length < 4) {
      // Tüm destelerden tüm kartları al
      final decks = await repo.getAllDecks();
      final allFlashcards = <Flashcard>[];
      for (final deck in decks) {
        if (deck.id != null) {
          final deckCards = await repo.getCardsByDeckId(deck.id!);
          allFlashcards.addAll(deckCards);
        }
      }
      cards = allFlashcards;
    }

    if (cards.length < 4) {
      // Hâlâ yeterli kart yok
      if (mounted) {
        setState(() {
          _isLoading = false;
          _questions = [];
        });
      }
      return;
    }

    // Kartlardan quiz soruları oluştur
    final random = Random();
    cards.shuffle(random);
    final questionCards = cards.take(min(10, cards.length)).toList();

    final questions = <QuizQuestion>[];
    for (final card in questionCards) {
      // 4 şıklı seçenek oluştur
      final wrongOptions = cards
          .where((c) => c.id != card.id)
          .map((c) => c.backText)
          .toList()
        ..shuffle(random);

      final options = <String>[card.backText];
      for (final wrong in wrongOptions.take(3)) {
        if (!options.contains(wrong)) {
          options.add(wrong);
        }
      }

      // 4'ten az şık varsa tamamla
      while (options.length < 4) {
        options.add('—');
      }

      options.shuffle(random);
      final correctIndex = options.indexOf(card.backText);

      questions.add(QuizQuestion(
        questionText: card.frontText,
        options: options.take(4).toList(),
        correctOptionIndex: correctIndex,
      ));
    }

    if (mounted) {
      setState(() {
        _questions = questions;
        _isLoading = false;
      });
    }
  }

  void _answerQuestion(int selectedIndex) {
    if (_isAnswered) return;

    setState(() {
      _selectedOptionIndex = selectedIndex;
      _isAnswered = true;

      if (selectedIndex == _questions[_currentQuestionIndex].correctOptionIndex) {
        _score++;
      }
    });

    // Kısa animasyon
    _animationController.forward().then((_) {
      _animationController.reverse();
    });
  }

  void _nextQuestion() {
    setState(() {
      _isAnswered = false;
      _selectedOptionIndex = null;

      if (_currentQuestionIndex < _questions.length - 1) {
        _currentQuestionIndex++;
      } else {
        _showResultScreen();
      }
    });
  }

  void _showResultScreen() {
    final l10n = AppLocalizations.of(context)!;
    // Quiz istatistiklerini kaydet
    ref
        .read(userStatsProvider.notifier)
        .recordQuizResult(_score, _questions.length);

    final percentage = (_score / _questions.length * 100).round();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: percentage >= 70
                      ? AppColors.success.withValues(alpha: 0.1)
                      : AppColors.warning.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Text(
                  percentage >= 70 ? '🎉' : '💪',
                  style: const TextStyle(fontSize: 48),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                percentage >= 70 ? l10n.quizResultGreat : l10n.quizResultGoodTry,
                style: GoogleFonts.poppins(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                l10n.quizResultScore(_score, _questions.length, percentage),
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 24),
              // İlerleme göstergesi
              SizedBox(
                width: 120,
                height: 120,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    CircularProgressIndicator(
                      value: _score / _questions.length,
                      backgroundColor: Colors.grey.shade200,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        percentage >= 70
                            ? AppColors.success
                            : AppColors.warning,
                      ),
                      strokeWidth: 8,
                    ),
                    Center(
                      child: Text(
                        '%$percentage',
                        style: GoogleFonts.poppins(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context); // Dialog kapat
                    Navigator.pop(context); // Quiz ekranından çık
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    l10n.returnToHome,
                    style: GoogleFonts.poppins(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    if (_isLoading) {
      return Scaffold(
        backgroundColor: AppColors.surfaceVariant,
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: Text(l10n.quizTitle,
              style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary)),
        ),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    if (_questions.isEmpty) {
      return Scaffold(
        backgroundColor: AppColors.surfaceVariant,
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: Text(l10n.quizTitle,
              style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary)),
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(40),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.08),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.quiz_outlined,
                    size: 48,
                    color: AppColors.primary.withValues(alpha: 0.5),
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  l10n.quizNotEnoughCards,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.quizNotEnoughCardsDesc,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final currentQ = _questions[_currentQuestionIndex];

    return Scaffold(
      backgroundColor: AppColors.surfaceVariant,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text(
          '${l10n.quizTitle} (${_currentQuestionIndex + 1}/${_questions.length})',
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.black87),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // İlerleme Çubuğu
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: (_currentQuestionIndex + 1) / _questions.length,
                backgroundColor: Colors.grey.shade200,
                valueColor:
                    const AlwaysStoppedAnimation<Color>(AppColors.primary),
                minHeight: 6,
              ),
            ),
            const SizedBox(height: 8),
            // Skor göstergesi
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Icon(Icons.check_circle_rounded,
                    size: 16, color: AppColors.success),
                const SizedBox(width: 4),
                Text(
                  '$_score',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.success,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Soru Kartı
            Container(
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: AppColors.cardBorder),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.cardShadow,
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Text(
                    l10n.quizMeaningQuestion,
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: AppColors.textHint,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    currentQ.questionText,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Şıklar
            Expanded(
              child: ListView.builder(
                itemCount: currentQ.options.length,
                itemBuilder: (context, index) {
                  final optionText = currentQ.options[index];

                  Color borderColor = AppColors.cardBorder;
                  Color bgColor = Colors.white;
                  Color textColor = AppColors.textPrimary;
                  IconData? trailingIcon;
                  Color? iconColor;

                  if (_isAnswered) {
                    if (index == currentQ.correctOptionIndex) {
                      bgColor = AppColors.correctBg;
                      borderColor = AppColors.correct;
                      textColor = AppColors.correct;
                      trailingIcon = Icons.check_circle_rounded;
                      iconColor = AppColors.correct;
                    } else if (index == _selectedOptionIndex) {
                      bgColor = AppColors.incorrectBg;
                      borderColor = AppColors.incorrect;
                      textColor = AppColors.incorrect;
                      trailingIcon = Icons.cancel_rounded;
                      iconColor = AppColors.incorrect;
                    }
                  }

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: ScaleTransition(
                      scale: _isAnswered &&
                              (index == _selectedOptionIndex ||
                                  index == currentQ.correctOptionIndex)
                          ? _scaleAnimation
                          : const AlwaysStoppedAnimation(1.0),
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
                            children: [
                              // Şık harfi (A, B, C, D)
                              Container(
                                width: 32,
                                height: 32,
                                decoration: BoxDecoration(
                                  color: _isAnswered &&
                                          index == currentQ.correctOptionIndex
                                      ? AppColors.correct.withValues(alpha: 0.15)
                                      : AppColors.primary.withValues(alpha: 0.06),
                                  shape: BoxShape.circle,
                                ),
                                child: Center(
                                  child: Text(
                                    String.fromCharCode(65 + index),
                                    style: GoogleFonts.poppins(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: textColor,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  optionText,
                                  style: GoogleFonts.poppins(
                                    fontSize: 15,
                                    color: textColor,
                                    fontWeight: _isAnswered &&
                                            (index ==
                                                    currentQ
                                                        .correctOptionIndex ||
                                                index == _selectedOptionIndex)
                                        ? FontWeight.bold
                                        : FontWeight.w500,
                                  ),
                                ),
                              ),
                              if (trailingIcon != null)
                                Icon(trailingIcon, color: iconColor, size: 22),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            // Sonraki Soru Butonu
            if (_isAnswered)
              ElevatedButton(
                onPressed: _nextQuestion,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  _currentQuestionIndex < _questions.length - 1
                      ? l10n.quizNextQuestion
                      : l10n.quizComplete,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
