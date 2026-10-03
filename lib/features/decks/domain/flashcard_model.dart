/// Kelime kartı modeli - SQLite veritabanında saklanır
class Flashcard {
  final int? id;
  final int deckId;
  final String frontText;     // Ön yüz (öğrenilen dildeki kelime)
  final String backText;      // Arka yüz (çeviri/anlam)
  final String? exampleSentence;
  final DateTime createdAt;

  // SM-2 Spaced Repetition alanları
  double easeFactor;          // Kolaylık çarpanı (varsayılan 2.5)
  int interval;               // Tekrar aralığı (gün cinsinden)
  int repetition;             // Başarılı tekrar sayısı
  DateTime? nextReviewDate;   // Bir sonraki gözden geçirme tarihi
  int quality;                // Son kalite puanı (0-5)

  Flashcard({
    this.id,
    required this.deckId,
    required this.frontText,
    required this.backText,
    this.exampleSentence,
    DateTime? createdAt,
    this.easeFactor = 2.5,
    this.interval = 0,
    this.repetition = 0,
    this.nextReviewDate,
    this.quality = 0,
  }) : createdAt = createdAt ?? DateTime.now();

  /// SQLite map'inden model oluşturur
  factory Flashcard.fromMap(Map<String, dynamic> map) {
    return Flashcard(
      id: map['id'] as int?,
      deckId: map['deck_id'] as int,
      frontText: map['front_text'] as String,
      backText: map['back_text'] as String,
      exampleSentence: map['example_sentence'] as String?,
      createdAt: DateTime.parse(map['created_at'] as String),
      easeFactor: (map['ease_factor'] as num?)?.toDouble() ?? 2.5,
      interval: map['interval'] as int? ?? 0,
      repetition: map['repetition'] as int? ?? 0,
      nextReviewDate: map['next_review_date'] != null
          ? DateTime.parse(map['next_review_date'] as String)
          : null,
      quality: map['quality'] as int? ?? 0,
    );
  }

  /// Modeli SQLite map'ine çevirir
  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'deck_id': deckId,
      'front_text': frontText,
      'back_text': backText,
      'example_sentence': exampleSentence,
      'created_at': createdAt.toIso8601String(),
      'ease_factor': easeFactor,
      'interval': interval,
      'repetition': repetition,
      'next_review_date': nextReviewDate?.toIso8601String(),
      'quality': quality,
    };
  }

  /// Değiştirilmiş kopyasını döndürür
  Flashcard copyWith({
    int? id,
    int? deckId,
    String? frontText,
    String? backText,
    String? exampleSentence,
    DateTime? createdAt,
    double? easeFactor,
    int? interval,
    int? repetition,
    DateTime? nextReviewDate,
    int? quality,
  }) {
    return Flashcard(
      id: id ?? this.id,
      deckId: deckId ?? this.deckId,
      frontText: frontText ?? this.frontText,
      backText: backText ?? this.backText,
      exampleSentence: exampleSentence ?? this.exampleSentence,
      createdAt: createdAt ?? this.createdAt,
      easeFactor: easeFactor ?? this.easeFactor,
      interval: interval ?? this.interval,
      repetition: repetition ?? this.repetition,
      nextReviewDate: nextReviewDate ?? this.nextReviewDate,
      quality: quality ?? this.quality,
    );
  }

  /// Bugün tekrar edilmesi gerekiyor mu?
  bool get isDueForReview {
    if (nextReviewDate == null) return true;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final reviewDay = DateTime(
      nextReviewDate!.year,
      nextReviewDate!.month,
      nextReviewDate!.day,
    );
    return !reviewDay.isAfter(today);
  }
}
