import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

/// SQLite veritabanı yönetim sınıfı
/// Singleton pattern ile tek bir instance üzerinden tüm CRUD işlemleri yapılır
class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  static Database? _database;

  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  /// Veritabanı instance'ını döndürür (lazy initialization)
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  /// Veritabanını oluşturur ve tabloları başlatır
  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'memlingua.db');

    return await openDatabase(
      path,
      version: 2,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  /// Tablolar ilk oluşturulurken çalışır
  Future<void> _onCreate(Database db, int version) async {
    // Desteler tablosu
    await db.execute('''
      CREATE TABLE decks (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        description TEXT DEFAULT '',
        emoji TEXT,
        created_at TEXT NOT NULL,
        updated_at TEXT NOT NULL
      )
    ''');

    // Kelime kartları tablosu
    await db.execute('''
      CREATE TABLE flashcards (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        deck_id INTEGER NOT NULL,
        front_text TEXT NOT NULL,
        back_text TEXT NOT NULL,
        example_sentence TEXT,
        created_at TEXT NOT NULL,
        ease_factor REAL DEFAULT 2.5,
        interval INTEGER DEFAULT 0,
        repetition INTEGER DEFAULT 0,
        next_review_date TEXT,
        quality INTEGER DEFAULT 0,
        FOREIGN KEY (deck_id) REFERENCES decks (id) ON DELETE CASCADE
      )
    ''');

    // Kullanıcı istatistikleri tablosu
    await db.execute('''
      CREATE TABLE user_stats (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        total_cards_learned INTEGER DEFAULT 0,
        total_quizzes_taken INTEGER DEFAULT 0,
        total_correct_answers INTEGER DEFAULT 0,
        total_wrong_answers INTEGER DEFAULT 0,
        study_sessions INTEGER DEFAULT 0,
        last_study_date TEXT
      )
    ''');

    // Günlük çalışma kaydı tablosu
    await db.execute('''
      CREATE TABLE daily_activity (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        date TEXT NOT NULL UNIQUE,
        cards_studied INTEGER DEFAULT 0,
        cards_learned INTEGER DEFAULT 0,
        quiz_score INTEGER DEFAULT 0
      )
    ''');

    // Varsayılan istatistik kaydı oluştur
    await db.insert('user_stats', {
      'total_cards_learned': 0,
      'total_quizzes_taken': 0,
      'total_correct_answers': 0,
      'total_wrong_answers': 0,
      'study_sessions': 0,
    });
  }

  /// Veritabanı sürüm güncellemelerini yönetir
  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await db.execute('''
        CREATE TABLE IF NOT EXISTS daily_activity (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          date TEXT NOT NULL UNIQUE,
          cards_studied INTEGER DEFAULT 0,
          cards_learned INTEGER DEFAULT 0,
          quiz_score INTEGER DEFAULT 0
        )
      ''');
    }
  }

  // =========================================================================
  // DESTE (DECK) CRUD İŞLEMLERİ
  // =========================================================================

  /// Yeni deste ekler, eklenen deste ID'sini döndürür
  Future<int> insertDeck(Map<String, dynamic> deck) async {
    final db = await database;
    return await db.insert('decks', deck);
  }

  /// Tüm desteleri getirir (kart sayılarıyla birlikte)
  Future<List<Map<String, dynamic>>> getDecks() async {
    final db = await database;
    final decks = await db.rawQuery('''
      SELECT d.*, 
        COUNT(f.id) as card_count,
        SUM(CASE WHEN f.repetition >= 3 THEN 1 ELSE 0 END) as learned_count
      FROM decks d
      LEFT JOIN flashcards f ON d.id = f.deck_id
      GROUP BY d.id
      ORDER BY d.updated_at DESC
    ''');
    return decks;
  }

  /// Belirli bir desteyi ID ile getirir
  Future<Map<String, dynamic>?> getDeckById(int id) async {
    final db = await database;
    final results = await db.rawQuery('''
      SELECT d.*, 
        COUNT(f.id) as card_count,
        SUM(CASE WHEN f.repetition >= 3 THEN 1 ELSE 0 END) as learned_count
      FROM decks d
      LEFT JOIN flashcards f ON d.id = f.deck_id
      WHERE d.id = ?
      GROUP BY d.id
    ''', [id]);
    return results.isNotEmpty ? results.first : null;
  }

  /// Desteyi günceller
  Future<int> updateDeck(int id, Map<String, dynamic> deck) async {
    final db = await database;
    return await db.update('decks', deck, where: 'id = ?', whereArgs: [id]);
  }

  /// Desteyi siler (cascade ile kartları da siler)
  Future<int> deleteDeck(int id) async {
    final db = await database;
    await db.delete('flashcards', where: 'deck_id = ?', whereArgs: [id]);
    return await db.delete('decks', where: 'id = ?', whereArgs: [id]);
  }

  // =========================================================================
  // KELIME KARTI (FLASHCARD) CRUD İŞLEMLERİ
  // =========================================================================

  /// Yeni kart ekler
  Future<int> insertFlashcard(Map<String, dynamic> card) async {
    final db = await database;
    // Deste güncelleme tarihini de güncelle
    final deckId = card['deck_id'];
    await db.update(
      'decks',
      {'updated_at': DateTime.now().toIso8601String()},
      where: 'id = ?',
      whereArgs: [deckId],
    );
    return await db.insert('flashcards', card);
  }

  /// Bir destedeki tüm kartları getirir
  Future<List<Map<String, dynamic>>> getFlashcardsByDeckId(int deckId) async {
    final db = await database;
    return await db.query(
      'flashcards',
      where: 'deck_id = ?',
      whereArgs: [deckId],
      orderBy: 'created_at DESC',
    );
  }

  /// Bugün tekrar edilmesi gereken kartları getirir
  Future<List<Map<String, dynamic>>> getDueFlashcards(int deckId) async {
    final db = await database;
    final today = DateTime.now().toIso8601String().substring(0, 10);
    return await db.query(
      'flashcards',
      where: 'deck_id = ? AND (next_review_date IS NULL OR next_review_date <= ?)',
      whereArgs: [deckId, today],
      orderBy: 'next_review_date ASC',
    );
  }

  /// Tüm destelerden tekrar edilmesi gereken kartları getirir
  Future<List<Map<String, dynamic>>> getAllDueFlashcards() async {
    final db = await database;
    final today = DateTime.now().toIso8601String().substring(0, 10);
    return await db.query(
      'flashcards',
      where: 'next_review_date IS NULL OR next_review_date <= ?',
      whereArgs: [today],
      orderBy: 'next_review_date ASC',
    );
  }

  /// Kartı günceller (SM-2 sonuçları dahil)
  Future<int> updateFlashcard(int id, Map<String, dynamic> card) async {
    final db = await database;
    return await db.update('flashcards', card, where: 'id = ?', whereArgs: [id]);
  }

  /// Kartı siler
  Future<int> deleteFlashcard(int id) async {
    final db = await database;
    return await db.delete('flashcards', where: 'id = ?', whereArgs: [id]);
  }

  /// Toplam kart sayısını getirir
  Future<int> getTotalCardCount() async {
    final db = await database;
    final result = await db.rawQuery('SELECT COUNT(*) as count FROM flashcards');
    return (result.first['count'] as int?) ?? 0;
  }

  /// Öğrenilmiş kart sayısını getirir (3+ başarılı tekrar)
  Future<int> getLearnedCardCount() async {
    final db = await database;
    final result = await db.rawQuery(
      'SELECT COUNT(*) as count FROM flashcards WHERE repetition >= 3',
    );
    return (result.first['count'] as int?) ?? 0;
  }

  // =========================================================================
  // İSTATİSTİK İŞLEMLERİ
  // =========================================================================

  /// Kullanıcı istatistiklerini getirir
  Future<Map<String, dynamic>> getUserStats() async {
    final db = await database;
    final results = await db.query('user_stats', limit: 1);
    if (results.isEmpty) {
      await db.insert('user_stats', {
        'total_cards_learned': 0,
        'total_quizzes_taken': 0,
        'total_correct_answers': 0,
        'total_wrong_answers': 0,
        'study_sessions': 0,
      });
      final newResults = await db.query('user_stats', limit: 1);
      return newResults.first;
    }
    return results.first;
  }

  /// Quiz tamamlandığında istatistikleri günceller
  Future<void> updateQuizStats(int correctAnswers, int totalQuestions) async {
    final db = await database;
    await db.rawUpdate('''
      UPDATE user_stats SET
        total_quizzes_taken = total_quizzes_taken + 1,
        total_correct_answers = total_correct_answers + ?,
        total_wrong_answers = total_wrong_answers + ?
      WHERE id = 1
    ''', [correctAnswers, totalQuestions - correctAnswers]);
  }

  /// Çalışma oturumu kaydeder
  Future<void> recordStudySession(int cardsStudied) async {
    final db = await database;
    await db.rawUpdate('''
      UPDATE user_stats SET
        study_sessions = study_sessions + 1,
        last_study_date = ?
      WHERE id = 1
    ''', [DateTime.now().toIso8601String()]);

    // Günlük aktivite kaydı
    final today = DateTime.now().toIso8601String().substring(0, 10);
    final existing = await db.query(
      'daily_activity',
      where: 'date = ?',
      whereArgs: [today],
    );

    if (existing.isEmpty) {
      await db.insert('daily_activity', {
        'date': today,
        'cards_studied': cardsStudied,
        'cards_learned': 0,
        'quiz_score': 0,
      });
    } else {
      await db.rawUpdate('''
        UPDATE daily_activity SET
          cards_studied = cards_studied + ?
        WHERE date = ?
      ''', [cardsStudied, today]);
    }
  }

  /// Bugünkü çalışma verilerini getirir
  Future<Map<String, dynamic>?> getTodayActivity() async {
    final db = await database;
    final today = DateTime.now().toIso8601String().substring(0, 10);
    final results = await db.query(
      'daily_activity',
      where: 'date = ?',
      whereArgs: [today],
    );
    return results.isNotEmpty ? results.first : null;
  }

  /// Veritabanını kapatır
  Future<void> close() async {
    final db = await database;
    await db.close();
    _database = null;
  }
}
