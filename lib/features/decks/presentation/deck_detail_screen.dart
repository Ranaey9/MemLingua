import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mem_lingua/core/constants/app_colors.dart';
import 'package:mem_lingua/core/services/tts_service.dart';
import 'package:mem_lingua/features/decks/data/deck_providers.dart';
import 'package:mem_lingua/features/decks/domain/flashcard_model.dart';
import 'package:mem_lingua/l10n/app_localizations.dart';

/// ===========================================================================
/// DESTE DETAY EKRANI - Kelime kartlarını listeler ve yönetir
/// ===========================================================================
class DeckDetailScreen extends ConsumerStatefulWidget {
  final int deckId;
  final String deckTitle;

  const DeckDetailScreen({
    super.key,
    required this.deckId,
    required this.deckTitle,
  });

  @override
  ConsumerState<DeckDetailScreen> createState() => _DeckDetailScreenState();
}

class _DeckDetailScreenState extends ConsumerState<DeckDetailScreen> {
  final TtsService _ttsService = TtsService();

  @override
  void initState() {
    super.initState();
    _ttsService.initialize();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final cardsAsync = ref.watch(cardsProvider(widget.deckId));

    return Scaffold(
      backgroundColor: AppColors.surfaceVariant,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text(
          widget.deckTitle,
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.black87),
      ),
      body: cardsAsync.when(
        data: (cards) {
          if (cards.isEmpty) {
            return _buildEmptyState(l10n);
          }
          return ListView.builder(
            padding: const EdgeInsets.all(20),
            itemCount: cards.length,
            itemBuilder: (context, index) {
              final card = cards[index];
              return _buildCardItem(context, card, l10n);
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(
          child: Text('${l10n.l10nError}: $error'),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddWordBottomSheet(l10n),
        backgroundColor: AppColors.primary,
        icon: const Icon(Icons.add, color: Colors.white),
        label: Text(
          l10n.addCard,
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState(AppLocalizations l10n) {
    return Center(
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
                Icons.style_outlined,
                size: 48,
                color: AppColors.primary.withValues(alpha: 0.5),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              l10n.noWordsInDeck,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCardItem(
    BuildContext context,
    Flashcard card,
    AppLocalizations l10n,
  ) {
    return Dismissible(
      key: Key('card_${card.id}'),
      direction: DismissDirection.endToStart,
      background: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: AppColors.error,
          borderRadius: BorderRadius.circular(16),
        ),
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        child: const Icon(Icons.delete_rounded, color: Colors.white),
      ),
      onDismissed: (_) async {
        if (card.id != null) {
          await ref.read(deckRepositoryProvider).deleteCard(card.id!);
          ref.invalidate(cardsProvider(widget.deckId));
          ref.invalidate(decksProvider);
        }
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.cardBorder),
          boxShadow: [
            BoxShadow(
              color: AppColors.cardShadow,
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            // Sol taraf - kelime bilgileri
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    card.frontText,
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    card.backText,
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  if (card.exampleSentence != null &&
                      card.exampleSentence!.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Text(
                      card.exampleSentence!,
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        fontStyle: FontStyle.italic,
                        color: AppColors.textHint,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ),
            // Sağ taraf - SM-2 durumu ve TTS
            Column(
              children: [
                // TTS butonu
                IconButton(
                  icon: const Icon(
                    Icons.volume_up_rounded,
                    color: AppColors.primary,
                  ),
                  onPressed: () {
                    _ttsService.speak(card.frontText);
                  },
                ),
                // Öğrenme durumu göstergesi
                _buildStatusBadge(card),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusBadge(Flashcard card) {
    Color color;
    String text;

    if (card.repetition == 0) {
      color = AppColors.textHint;
      text = 'Yeni';
    } else if (card.repetition < 3) {
      color = AppColors.warning;
      text = 'Öğreniyor';
    } else {
      color = AppColors.success;
      text = 'Öğrenildi';
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: GoogleFonts.poppins(
          fontSize: 9,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }

  void _showAddWordBottomSheet(AppLocalizations l10n) {
    final frontController = TextEditingController();
    final backController = TextEditingController();
    final exampleController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom + 24,
          left: 24,
          right: 24,
          top: 24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Handle bar
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              l10n.newCardTitle,
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: frontController,
              decoration: InputDecoration(
                labelText: l10n.englishWord,
                hintText: l10n.englishWordHint,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              textCapitalization: TextCapitalization.sentences,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: backController,
              decoration: InputDecoration(
                labelText: l10n.turkishMeaning,
                hintText: l10n.turkishMeaningHint,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              textCapitalization: TextCapitalization.sentences,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: exampleController,
              decoration: InputDecoration(
                labelText: 'Örnek Cümle (opsiyonel)',
                hintText: 'She ate an apple.',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              textCapitalization: TextCapitalization.sentences,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () async {
                if (frontController.text.isNotEmpty &&
                    backController.text.isNotEmpty) {
                  final repo = ref.read(deckRepositoryProvider);
                  final newCard = Flashcard(
                    deckId: widget.deckId,
                    frontText: frontController.text.trim(),
                    backText: backController.text.trim(),
                    exampleSentence: exampleController.text.trim().isNotEmpty
                        ? exampleController.text.trim()
                        : null,
                  );
                  await repo.addCard(newCard);
                  ref.invalidate(cardsProvider(widget.deckId));
                  ref.invalidate(decksProvider);
                  if (context.mounted) Navigator.pop(context);
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 0,
              ),
              child: Text(
                l10n.add,
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
