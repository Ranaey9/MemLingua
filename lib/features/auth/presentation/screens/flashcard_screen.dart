import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mem_lingua/core/constants/app_colors.dart';
import 'package:mem_lingua/core/services/tts_service.dart';
import 'package:mem_lingua/features/decks/data/deck_providers.dart';
import 'package:mem_lingua/features/decks/domain/flashcard_model.dart';
import 'package:mem_lingua/features/study/utils/sm2_algorithm.dart';
import 'package:mem_lingua/features/study/presentation/widgets/flip_card.dart';
import 'package:mem_lingua/l10n/app_localizations.dart';


/// ===========================================================================
/// FLASHCARD ÇALIŞMA EKRANI
/// ===========================================================================
class FlashcardScreen extends ConsumerStatefulWidget {
  const FlashcardScreen({super.key});

  @override
  ConsumerState<FlashcardScreen> createState() => _FlashcardScreenState();
}

class _FlashcardScreenState extends ConsumerState<FlashcardScreen> {
  final TtsService _ttsService = TtsService();
  List<Flashcard> _cards = [];
  int _currentIndex = 0;
  bool _isLoading = true;
  bool _sessionComplete = false;
  int _knownCount = 0;
  int _unknownCount = 0;
  final GlobalKey<FlipCardState> _flipKey = GlobalKey<FlipCardState>();

  @override
  void initState() {
    super.initState();
    _ttsService.initialize();
    _loadDueCards();
  }

  Future<void> _loadDueCards() async {
    final repo = ref.read(deckRepositoryProvider);
    final dueCards = await repo.getAllDueCards();

    if (mounted) {
      setState(() {
        _cards = dueCards;
        _isLoading = false;
        if (_cards.isEmpty) _sessionComplete = true;
      });
    }
  }

  void _handleAnswer(bool isKnown) async {
    if (_cards.isEmpty) return;

    final currentCard = _cards[_currentIndex];
    final quality = SM2Algorithm.qualityFromKnown(isKnown);
    final updatedCard = SM2Algorithm.calculate(currentCard, quality);

    // Veritabanını güncelle
    final repo = ref.read(deckRepositoryProvider);
    await repo.updateCard(updatedCard);

    setState(() {
      if (isKnown) {
        _knownCount++;
      } else {
        _unknownCount++;
      }

      if (_currentIndex < _cards.length - 1) {
        _currentIndex++;
        _flipKey.currentState?.reset();
      } else {
        _sessionComplete = true;
        // Çalışma oturumunu kaydet
        repo.recordStudySession(_cards.length);
        ref.invalidate(userStatsProvider);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    if (_isLoading) {
      return Scaffold(
        backgroundColor: AppColors.surfaceVariant,
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: Text(
            l10n.myDeckListTitle,
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
        ),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    if (_sessionComplete) {
      return _buildCompletionScreen(l10n);
    }

    final currentCard = _cards[_currentIndex];

    return Scaffold(
      backgroundColor: AppColors.surfaceVariant,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text(
          '${_currentIndex + 1} / ${_cards.length}',
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.black87),
        actions: [
          IconButton(
            icon: const Icon(Icons.volume_up_rounded, color: AppColors.primary),
            onPressed: () => _ttsService.speak(currentCard.frontText),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // İlerleme Çubuğu
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: (_currentIndex + 1) / _cards.length,
                backgroundColor: Colors.grey.shade200,
                valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
                minHeight: 6,
              ),
            ),
            const SizedBox(height: 8),
            // Doğru/Yanlış sayacı
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildCounter(
                  icon: Icons.check_circle_rounded,
                  count: _knownCount,
                  color: AppColors.success,
                ),
                const SizedBox(width: 24),
                _buildCounter(
                  icon: Icons.cancel_rounded,
                  count: _unknownCount,
                  color: AppColors.error,
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Flip Card
            Expanded(
              child: FlipCard(
                key: _flipKey,
                frontText: currentCard.frontText,
                backText: currentCard.backText,
                exampleSentence: currentCard.exampleSentence,
              ),
            ),
            const SizedBox(height: 24),

            // Alt Butonlar (Biliyorum / Bilmiyorum)
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _handleAnswer(false),
                    icon: Icon(Icons.close_rounded, color: AppColors.error),
                    label: Text(
                      l10n.studyDontKnow,
                      style: GoogleFonts.poppins(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: AppColors.error,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      side: BorderSide(color: AppColors.error.withValues(alpha: 0.3)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _handleAnswer(true),
                    icon: const Icon(Icons.check_rounded, color: Colors.white),
                    label: Text(
                      'Biliyorum',
                      style: GoogleFonts.poppins(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.success,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 0,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildCounter({
    required IconData icon,
    required int count,
    required Color color,
  }) {
    return Row(
      children: [
        Icon(icon, size: 18, color: color),
        const SizedBox(width: 4),
        Text(
          '$count',
          style: GoogleFonts.poppins(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: color,
          ),
        ),
      ],
    );
  }

  Widget _buildCompletionScreen(AppLocalizations l10n) {
    final total = _knownCount + _unknownCount;
    final percentage = total > 0 ? (_knownCount / total * 100).round() : 0;

    return Scaffold(
      backgroundColor: AppColors.surfaceVariant,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          l10n.myDeckListTitle,
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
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
                child: total > 0
                    ? Text(
                        '🎉',
                        style: const TextStyle(fontSize: 56),
                      )
                    : Icon(
                        Icons.inbox_rounded,
                        size: 56,
                        color: AppColors.primary.withValues(alpha: 0.5),
                      ),
              ),
              const SizedBox(height: 24),
              Text(
                total > 0 ? l10n.studyCompletedTitle : 'Bugün çalışılacak kart yok',
                style: GoogleFonts.poppins(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              if (total > 0) ...[
                Text(
                  'Bu oturumda $total kart çalıştın',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildResultStat(
                      label: 'Doğru',
                      value: '$_knownCount',
                      color: AppColors.success,
                    ),
                    const SizedBox(width: 32),
                    _buildResultStat(
                      label: 'Yanlış',
                      value: '$_unknownCount',
                      color: AppColors.error,
                    ),
                    const SizedBox(width: 32),
                    _buildResultStat(
                      label: 'Başarı',
                      value: '%$percentage',
                      color: AppColors.primary,
                    ),
                  ],
                ),
              ] else
                Text(
                  'Yeni kart ekleyerek çalışmaya başlayabilirsin!',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                ),
              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    'Ana Sayfaya Dön',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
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

  Widget _buildResultStat({
    required String label,
    required String value,
    required Color color,
  }) {
    return Column(
      children: [
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 12,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}
