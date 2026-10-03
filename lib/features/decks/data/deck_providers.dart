import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mem_lingua/features/decks/data/deck_repository.dart';
import 'package:mem_lingua/features/decks/domain/deck_model.dart';
import 'package:mem_lingua/features/decks/domain/flashcard_model.dart';

/// Repository provider
final deckRepositoryProvider = Provider<DeckRepository>((ref) {
  return DeckRepository();
});

/// Tüm desteleri izleyen provider
final decksProvider = AsyncNotifierProvider<DecksNotifier, List<Deck>>(() {
  return DecksNotifier();
});

/// Belirli bir destedeki kartları izleyen FutureProvider ailesi
final cardsProvider = FutureProvider.family<List<Flashcard>, int>((ref, deckId) async {
  return await ref.read(deckRepositoryProvider).getCardsByDeckId(deckId);
});

/// Kullanıcı istatistiklerini izleyen provider
final userStatsProvider =
    AsyncNotifierProvider<UserStatsNotifier, Map<String, dynamic>>(() {
  return UserStatsNotifier();
});

// =========================================================================
// DESTE NOTİFİER'I
// =========================================================================

class DecksNotifier extends AsyncNotifier<List<Deck>> {
  @override
  Future<List<Deck>> build() async {
    return await ref.read(deckRepositoryProvider).getAllDecks();
  }

  /// Yeni deste oluşturur
  Future<int> createDeck({
    required String title,
    String description = '',
    String? emoji,
  }) async {
    final repo = ref.read(deckRepositoryProvider);
    final deck = Deck(
      title: title,
      description: description,
      emoji: emoji,
    );
    final id = await repo.createDeck(deck);
    state = AsyncData(await repo.getAllDecks());
    return id;
  }

  /// Desteyi günceller
  Future<void> updateDeck(Deck deck) async {
    final repo = ref.read(deckRepositoryProvider);
    await repo.updateDeck(deck);
    state = AsyncData(await repo.getAllDecks());
  }

  /// Desteyi siler
  Future<void> deleteDeck(int id) async {
    final repo = ref.read(deckRepositoryProvider);
    await repo.deleteDeck(id);
    state = AsyncData(await repo.getAllDecks());
  }

  /// Listeyi yeniler
  Future<void> refresh() async {
    state = AsyncData(await ref.read(deckRepositoryProvider).getAllDecks());
  }
}

// =========================================================================
// İSTATİSTİK NOTİFİER'I
// =========================================================================

class UserStatsNotifier extends AsyncNotifier<Map<String, dynamic>> {
  @override
  Future<Map<String, dynamic>> build() async {
    final repo = ref.read(deckRepositoryProvider);
    final stats = await repo.getUserStats();
    final totalCards = await repo.getTotalCardCount();
    final learnedCards = await repo.getLearnedCardCount();
    return {
      ...stats,
      'total_cards': totalCards,
      'learned_cards': learnedCards,
    };
  }

  /// Quiz sonuçlarını kaydeder
  Future<void> recordQuizResult(int correct, int total) async {
    await ref.read(deckRepositoryProvider).updateQuizStats(correct, total);
    ref.invalidateSelf();
  }

  /// Çalışma oturumunu kaydeder
  Future<void> recordStudySession(int cardsStudied) async {
    await ref.read(deckRepositoryProvider).recordStudySession(cardsStudied);
    ref.invalidateSelf();
  }

  /// İstatistikleri yeniler
  Future<void> refresh() async {
    ref.invalidateSelf();
  }
}
