import 'dart:math';
import 'package:mem_lingua/features/decks/domain/flashcard_model.dart';

/// SM-2 (SuperMemo 2) Aralıklı Tekrar Algoritması
///
/// Kullanıcının cevap kalitesine göre bir sonraki tekrar zamanını hesaplar.
/// Kalite puanları:
///   0 - Hiç hatırlamadı (blackout)
///   1 - Yanlış cevap, doğruyu görünce tanıdı
///   2 - Yanlış cevap ama doğruya yakındı
///   3 - Doğru cevap, hatırlaması zor oldu
///   4 - Doğru cevap, biraz düşündükten sonra
///   5 - Doğru cevap, anında hatırladı
class SM2Algorithm {
  SM2Algorithm._();

  /// Kartı kalite puanına göre günceller ve sonraki tekrar tarihini hesaplar
  ///
  /// [card] - Güncellenecek kart
  /// [quality] - Cevap kalitesi (0-5)
  /// Dönen değer: Güncellenmiş kart
  static Flashcard calculate(Flashcard card, int quality) {
    // Kaliteyi 0-5 arasında sınırla
    quality = quality.clamp(0, 5);

    double newEaseFactor = card.easeFactor;
    int newInterval = card.interval;
    int newRepetition = card.repetition;

    if (quality >= 3) {
      // Başarılı cevap
      switch (newRepetition) {
        case 0:
          newInterval = 1; // İlk başarılı: 1 gün sonra
          break;
        case 1:
          newInterval = 6; // İkinci başarılı: 6 gün sonra
          break;
        default:
          // Sonraki tekrarlar: önceki aralık × kolaylık çarpanı
          newInterval = (card.interval * card.easeFactor).round();
          break;
      }
      newRepetition++;
    } else {
      // Başarısız cevap: sıfırla, yarın tekrar et
      newRepetition = 0;
      newInterval = 1;
    }

    // Kolaylık çarpanını güncelle (SM-2 formülü)
    newEaseFactor = card.easeFactor +
        (0.1 - (5 - quality) * (0.08 + (5 - quality) * 0.02));

    // Minimum kolaylık çarpanı 1.3'ün altına düşmemeli
    newEaseFactor = max(1.3, newEaseFactor);

    // Bir sonraki tekrar tarihini hesapla
    final nextReviewDate = DateTime.now().add(Duration(days: newInterval));

    return card.copyWith(
      easeFactor: newEaseFactor,
      interval: newInterval,
      repetition: newRepetition,
      nextReviewDate: nextReviewDate,
      quality: quality,
    );
  }

  /// Basitleştirilmiş kalite hesabı:
  /// Kullanıcı "Biliyorum" derse quality=4, "Bilmiyorum" derse quality=1
  static int qualityFromKnown(bool isKnown) {
    return isKnown ? 4 : 1;
  }

  /// Kartın öğrenilme durumunu belirler
  static CardStatus getCardStatus(Flashcard card) {
    if (card.repetition == 0) return CardStatus.newCard;
    if (card.repetition < 3) return CardStatus.learning;
    return CardStatus.learned;
  }
}

/// Kart öğrenme durumu
enum CardStatus {
  newCard,    // Hiç çalışılmamış
  learning,   // Öğrenme aşamasında
  learned,    // Öğrenilmiş (3+ başarılı tekrar)
}
