import 'package:mem_lingua/core/database/database_helper.dart';
import 'package:mem_lingua/features/decks/domain/deck_model.dart';
import 'package:mem_lingua/features/decks/domain/flashcard_model.dart';

/// Deste ve kart işlemlerini veritabanı üzerinden yöneten repository
class DeckRepository {
  final DatabaseHelper _db = DatabaseHelper();

  // =========================================================================
  // DESTE İŞLEMLERİ
  // =========================================================================

  /// Yeni deste oluşturur, oluşturulan deste ID'sini döndürür
  Future<int> createDeck(Deck deck) async {
    return await _db.insertDeck(deck.toMap());
  }

  /// Tüm desteleri getirir
  Future<List<Deck>> getAllDecks() async {
    final maps = await _db.getDecks();
    return maps.map((map) => Deck.fromMap(map)).toList();
  }

  /// Belirli bir desteyi ID ile getirir
  Future<Deck?> getDeckById(int id) async {
    final map = await _db.getDeckById(id);
    if (map == null) return null;
    return Deck.fromMap(map);
  }

  /// Desteyi günceller
  Future<void> updateDeck(Deck deck) async {
    if (deck.id == null) return;
    await _db.updateDeck(deck.id!, {
      ...deck.toMap(),
      'updated_at': DateTime.now().toIso8601String(),
    });
  }

  /// Desteyi siler
  Future<void> deleteDeck(int id) async {
    await _db.deleteDeck(id);
  }

  // =========================================================================
  // KART İŞLEMLERİ
  // =========================================================================

  /// Desteye yeni kart ekler
  Future<int> addCard(Flashcard card) async {
    return await _db.insertFlashcard(card.toMap());
  }

  /// Bir destedeki tüm kartları getirir
  Future<List<Flashcard>> getCardsByDeckId(int deckId) async {
    final maps = await _db.getFlashcardsByDeckId(deckId);
    return maps.map((map) => Flashcard.fromMap(map)).toList();
  }

  /// Bugün tekrar edilmesi gereken kartları getirir (belirli deste)
  Future<List<Flashcard>> getDueCards(int deckId) async {
    final maps = await _db.getDueFlashcards(deckId);
    return maps.map((map) => Flashcard.fromMap(map)).toList();
  }

  /// Tüm destelerden tekrar edilmesi gereken kartları getirir
  Future<List<Flashcard>> getAllDueCards() async {
    final maps = await _db.getAllDueFlashcards();
    return maps.map((map) => Flashcard.fromMap(map)).toList();
  }

  /// Kartı günceller (SM-2 sonuçları dahil)
  Future<void> updateCard(Flashcard card) async {
    if (card.id == null) return;
    await _db.updateFlashcard(card.id!, card.toMap());
  }

  /// Kartı siler
  Future<void> deleteCard(int id) async {
    await _db.deleteFlashcard(id);
  }

  // =========================================================================
  // İSTATİSTİK İŞLEMLERİ
  // =========================================================================

  /// Toplam kart sayısını getirir
  Future<int> getTotalCardCount() async {
    return await _db.getTotalCardCount();
  }

  /// Öğrenilmiş kart sayısını getirir
  Future<int> getLearnedCardCount() async {
    return await _db.getLearnedCardCount();
  }

  /// Kullanıcı istatistiklerini getirir
  Future<Map<String, dynamic>> getUserStats() async {
    return await _db.getUserStats();
  }

  /// Quiz istatistiklerini günceller
  Future<void> updateQuizStats(int correct, int total) async {
    await _db.updateQuizStats(correct, total);
  }

  /// Çalışma oturumu kaydeder
  Future<void> recordStudySession(int cardsStudied) async {
    await _db.recordStudySession(cardsStudied);
  }

  /// Bugünkü aktiviteyi getirir
  Future<Map<String, dynamic>?> getTodayActivity() async {
    return await _db.getTodayActivity();
  }
}
