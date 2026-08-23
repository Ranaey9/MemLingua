import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mem_lingua/l10n/app_localizations.dart';

// Klasörün içine girildiğinde kelimelerin listeleneceği ve yeni kart ekleneceği ekran
class DeckDetailScreen extends ConsumerStatefulWidget {
  final String deckName; // Tıklanan klasörün/destenin adı

  const DeckDetailScreen({super.key, required this.deckName});

  @override
  ConsumerState<DeckDetailScreen> createState() => _DeckDetailScreenState();
}

class _DeckDetailScreenState extends ConsumerState<DeckDetailScreen> {
  // Bu destenin içindeki kelimeleri tutan geçici liste (İngilizce ve Türkçe karşılıkları)
  final List<Map<String, String>> _words = [];

  // Yeni kelime kartı eklemek için açılan dialog penceresi
  void _showAddWordDialog() {
    final TextEditingController englishController = TextEditingController();
    final TextEditingController turkishController = TextEditingController();
    final l10n = AppLocalizations.of(context)!; // Yerelleştirme metinleri

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(l10n.newCardTitle),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // İngilizce kelime giriş alanı
              TextField(
                controller: englishController,
                decoration: InputDecoration(
                  labelText: l10n.englishWord,
                  hintText: l10n.englishWordHint,
                ),
              ),
              const SizedBox(height: 12),
              // Türkçe anlam giriş alanı
              TextField(
                controller: turkishController,
                decoration: InputDecoration(
                  labelText: l10n.turkishMeaning,
                  hintText: l10n.turkishMeaningHint,
                ),
              ),
            ],
          ),
          actions: [
            // İptal butonu
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(l10n.cancel),
            ),
            // Ekle butonu
            ElevatedButton(
              onPressed: () {
                // Alanlar boş değilse kelimeyi listeye ekle
                if (englishController.text.isNotEmpty &&
                    turkishController.text.isNotEmpty) {
                  setState(() {
                    _words.add({
                      'english': englishController.text.trim(),
                      'turkish': turkishController.text.trim(),
                    });
                  });
                  Navigator.pop(context); // Dialogu kapat
                }
              },
              child: Text(l10n.add),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = const Color(0xFF6C5CE7); // Ana tema rengi (Mor)
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.deckName), // Üst bar başlığı olarak deste adını yaz
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: _words.isEmpty
                ? Center(
                    // Eğer henüz kelime eklenmediyse gösterilecek boş durum mesajı
                    child: Text(
                      l10n.noWordsInDeck,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.grey),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _words.length,
                    itemBuilder: (context, index) {
                      final word = _words[index];
                      // Eklenen kelimelerin listelendiği kart tasarımı
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                          side: BorderSide(color: Colors.grey.shade200),
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 8,
                          ),
                          title: Text(
                            word['english'] ?? '',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          subtitle: Text(
                            word['turkish'] ?? '',
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 14,
                            ),
                          ),
                          trailing: Icon(
                            Icons.style_rounded,
                            color: primaryColor,
                            size: 20,
                          ),
                        ),
                      );
                    },
                  ),
          ),
          // En altta yer alan "Kart Ekle" ana butonu
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: _showAddWordDialog,
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  l10n.addCard,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
