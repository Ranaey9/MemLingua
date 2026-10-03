/// Deste (deck) modeli - Kelime kartlarını gruplayan klasör
class Deck {
  final int? id;
  final String title;
  final String description;
  final String? emoji;          // Deste ikonu (emoji)
  final DateTime createdAt;
  final DateTime updatedAt;
  int cardCount;                // Destedeki kart sayısı (hesaplanır)
  int learnedCount;             // Öğrenilen kart sayısı (hesaplanır)

  Deck({
    this.id,
    required this.title,
    this.description = '',
    this.emoji,
    DateTime? createdAt,
    DateTime? updatedAt,
    this.cardCount = 0,
    this.learnedCount = 0,
  })  : createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();

  /// SQLite map'inden model oluşturur
  factory Deck.fromMap(Map<String, dynamic> map) {
    return Deck(
      id: map['id'] as int?,
      title: map['title'] as String,
      description: map['description'] as String? ?? '',
      emoji: map['emoji'] as String?,
      createdAt: DateTime.parse(map['created_at'] as String),
      updatedAt: DateTime.parse(map['updated_at'] as String),
      cardCount: map['card_count'] as int? ?? 0,
      learnedCount: map['learned_count'] as int? ?? 0,
    );
  }

  /// Modeli SQLite map'ine çevirir
  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'title': title,
      'description': description,
      'emoji': emoji,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  /// Değiştirilmiş kopyasını döndürür
  Deck copyWith({
    int? id,
    String? title,
    String? description,
    String? emoji,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? cardCount,
    int? learnedCount,
  }) {
    return Deck(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      emoji: emoji ?? this.emoji,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      cardCount: cardCount ?? this.cardCount,
      learnedCount: learnedCount ?? this.learnedCount,
    );
  }

  /// İlerleme yüzdesi (0.0 - 1.0)
  double get progress {
    if (cardCount == 0) return 0.0;
    return learnedCount / cardCount;
  }
}
