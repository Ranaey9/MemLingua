import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mem_lingua/features/decks/presentation/deck_detail_screen.dart';
import 'package:mem_lingua/l10n/app_localizations.dart';

// Kullanıcının oluşturduğu tüm kelime klasörlerini/destelerini listeleyen ekran
class DeckListScreen extends ConsumerStatefulWidget {
  const DeckListScreen({super.key});

  @override
  ConsumerState<DeckListScreen> createState() => _DeckListScreenState();
}

class _DeckListScreenState extends ConsumerState<DeckListScreen> {
  // Klasör adlarını tutan liste
  final List<String> _decks = [];

  // Yeni klasör/deste oluşturmak için açılan dialog penceresi
  void _showAddDeckDialog() {
    final TextEditingController controller = TextEditingController();
    final l10n = AppLocalizations.of(context)!;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(l10n.addDeckTitle),
          content: TextField(
            controller: controller,
            decoration: InputDecoration(hintText: l10n.folderNameHint),
          ),
          actions: [
            // İptal butonu
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(l10n.cancel),
            ),
            // Oluştur butonu
            ElevatedButton(
              onPressed: () {
                if (controller.text.isNotEmpty) {
                  setState(() {
                    _decks.add(
                      controller.text.trim(),
                    ); // Listeye yeni deste ekle
                  });
                  Navigator.pop(context); // Dialogu kapat
                }
              },
              child: Text(l10n.create),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.myDeckListTitle)),
      body: _decks.isEmpty
          ? Center(
              child: Text(l10n.emptyDecks, textAlign: TextAlign.center),
            ) // Liste boşsa uyarı metni
          : ListView.builder(
              itemCount: _decks.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: ListTile(
                    leading: const Icon(Icons.folder, color: Color(0xFF6C5CE7)),
                    title: Text(_decks[index]),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      // Bir klasöre tıklandığında detay ekranına git ve deste adını taşı
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              DeckDetailScreen(deckName: _decks[index], deckTitle: '',),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
      // Yeni klasör ekleme ekranını açan sağ alttaki artı butonu
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddDeckDialog,
        child: const Icon(Icons.add),
      ),
    );
  }
}
