import json
import glob
import os

new_keys_en = {
    "quizResultGreat": "Great!",
    "quizResultGoodTry": "Good Try!",
    "quizResultScore": "{score} / {total} correct ({percentage}%)",
    "@quizResultScore": {
        "placeholders": {
            "score": {"type": "int"},
            "total": {"type": "int"},
            "percentage": {"type": "int"}
        }
    },
    "returnToHome": "Return to Home",
    "quizNotEnoughCards": "At least 4 cards are required for the quiz",
    "quizNotEnoughCardsDesc": "You can start taking quizzes by adding cards to your decks.",
    "quizMeaningQuestion": "What does this word mean?",
    "quizNextQuestion": "Next Question",
    "quizComplete": "Complete Quiz",
    "deckDeleted": "Deck successfully deleted",
    "noCardsYet": "No cards yet",
    "noCardsYetDesc": "You haven't added any cards to this deck yet. You can add new cards from the section below.",
    "frontSideLabel": "Front Side (English)",
    "frontSideHint": "e.g., Apple",
    "backSideLabel": "Back Side (Turkish)",
    "backSideHint": "e.g., Elma",
    "exampleSentenceLabel": "Example Sentence (Optional)",
    "addCardButton": "Add Card",
    "defaultUserName": "User",
    "studyCompletedTitle": "Congratulations!",
    "studyCompletedDesc": "You have studied all the cards in this deck for today.",
    "returnToCards": "Return to Cards",
    "studyDontKnow": "Don't Know",
    "studyHard": "Hard",
    "studyGood": "Good",
    "studyEasy": "Easy",
    "studyExample": "Example"
}

new_keys_tr = {
    "quizResultGreat": "Harika!",
    "quizResultGoodTry": "İyi Deneme!",
    "quizResultScore": "{score} / {total} doğru (%{percentage})",
    "@quizResultScore": {
        "placeholders": {
            "score": {"type": "int"},
            "total": {"type": "int"},
            "percentage": {"type": "int"}
        }
    },
    "returnToHome": "Ana Sayfaya Dön",
    "quizNotEnoughCards": "Quiz için en az 4 kart gerekli",
    "quizNotEnoughCardsDesc": "Destelerine kart ekleyerek quiz çözmeye başlayabilirsin.",
    "quizMeaningQuestion": "Bu kelimenin anlamı nedir?",
    "quizNextQuestion": "Sonraki Soru",
    "quizComplete": "Testi Tamamla",
    "deckDeleted": "Deste başarıyla silindi",
    "noCardsYet": "Henüz kart yok",
    "noCardsYetDesc": "Bu desteye henüz kart eklemedin. Alt kısımdaki bölümden yeni kartlar ekleyebilirsin.",
    "frontSideLabel": "Ön Yüz (İngilizce)",
    "frontSideHint": "Örn: Apple",
    "backSideLabel": "Arka Yüz (Türkçe)",
    "backSideHint": "Örn: Elma",
    "exampleSentenceLabel": "Örnek Cümle (İsteğe bağlı)",
    "addCardButton": "Kart Ekle",
    "defaultUserName": "Kullanıcı",
    "studyCompletedTitle": "Tebrikler!",
    "studyCompletedDesc": "Bugünlük bu destedeki tüm kartları çalıştın.",
    "returnToCards": "Kartlara Dön",
    "studyDontKnow": "Bilmiyorum",
    "studyHard": "Zor",
    "studyGood": "İyi",
    "studyEasy": "Kolay",
    "studyExample": "Örnek"
}

for file_path in glob.glob('lib/l10n/*.arb'):
    lang = os.path.basename(file_path).replace('app_', '').replace('.arb', '')
    with open(file_path, 'r', encoding='utf-8') as f:
        data = json.load(f)
    
    keys_to_add = new_keys_tr if lang == 'tr' else new_keys_en
    for k, v in keys_to_add.items():
        if k not in data:
            data[k] = v
            
    with open(file_path, 'w', encoding='utf-8') as f:
        json.dump(data, f, ensure_ascii=False, indent=2)

print("Updated all arb files.")
