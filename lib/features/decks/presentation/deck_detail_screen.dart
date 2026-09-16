import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mem_lingua/l10n/app_localizations.dart';

/// ===========================================================================
/// KELİME KARTI MODELİ (WORD ITEM MODEL)
/// ===========================================================================
class WordItem {
  final String id;
  final String englishWord;
  final String translatedWord;

  WordItem({
    required this.id,
    required this.englishWord,
    required this.translatedWord,
  });
}

/// ===========================================================================
/// KELİME DETAY VE KART EKLEME EKRANI (DECK DETAIL SCREEN)
/// ===========================================================================
class DeckDetailScreen extends ConsumerStatefulWidget {
  final String deckTitle;

  const DeckDetailScreen({super.key, required this.deckTitle, required String deckName});

  @override
  ConsumerState<DeckDetailScreen> createState() => _DeckDetailScreenState();
}

class _DeckDetailScreenState extends ConsumerState<DeckDetailScreen> {
  // Örnek Kelime Listesi
  final List<WordItem> _words = [
    WordItem(id: '1', englishWord: 'Apple', translatedWord: 'Elma'),
    WordItem(id: '2', englishWord: 'Book', translatedWord: 'Kitap'),
    WordItem(id: '3', englishWord: 'Computer', translatedWord: 'Bilgisayar'),
  ];

  /// Yeni Kelime Ekleme Alt Penceresi (Bottom Sheet)
  void _showAddWordBottomSheet(AppLocalizations l10n) {
    final engController = TextEditingController();
    final transController = TextEditingController();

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
            Text(
              'Yeni Kelime Ekle',
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: engController,
              decoration: InputDecoration(
                labelText: 'İngilizce Kelime',
                hintText: 'Örn: Journey',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: transController,
              decoration: InputDecoration(
                labelText: 'Çevirisi / Anlamı',
                hintText: 'Örn: Yolculuk',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                if (engController.text.isNotEmpty &&
                    transController.text.isNotEmpty) {
                  setState(() {
                    _words.add(
                      WordItem(
                        id: DateTime.now().toString(),
                        englishWord: engController.text,
                        translatedWord: transController.text,
                      ),
                    );
                  });
                  Navigator.pop(context);
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6C5CE7),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 0,
              ),
              child: Text(
                'Kelimeyi Ekle',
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

  @override
  Widget build(BuildContext context) {
    final primaryColor = const Color(0xFF6C5CE7);
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text(
          widget.deckTitle,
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
        child: _words.isEmpty
            ? Center(
                child: Text(
                  'Bu destede henüz kelime yok.',
                  style: GoogleFonts.poppins(color: Colors.grey),
                ),
              )
            : ListView.builder(
                itemCount: _words.length,
                itemBuilder: (context, index) {
                  final word = _words[index];
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.grey.shade200),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.01),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              word.englishWord,
                              style: GoogleFonts.poppins(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              word.translatedWord,
                              style: GoogleFonts.poppins(
                                fontSize: 13,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                        IconButton(
                          icon: const Icon(
                            Icons.volume_up_rounded,
                            color: Color(0xFF6C5CE7),
                          ),
                          onPressed: () {
                            // Sesli okuma (TTS) entegrasyonu buraya eklenebilir
                          },
                        ),
                      ],
                    ),
                  );
                },
              ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddWordBottomSheet(l10n),
        backgroundColor: primaryColor,
        icon: const Icon(Icons.add, color: Colors.white),
        label: Text(
          'Kelime Ekle',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
