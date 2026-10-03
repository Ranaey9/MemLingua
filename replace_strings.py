import os

replacements = {
    'lib/features/study/presentation/screens/quiz_screen.dart': [
        ("percentage >= 70 ? 'Harika!' : 'İyi Deneme!'", "percentage >= 70 ? l10n.quizResultGreat : l10n.quizResultGoodTry"),
        ("'$score / ${_questions.length} doğru (%$percentage)'", "l10n.quizResultScore(_score, _questions.length, percentage)"),
        ("'Ana Sayfaya Dön'", "l10n.returnToHome"),
        ("'Quiz için en az 4 kart gerekli'", "l10n.quizNotEnoughCards"),
        ("'Destelerine kart ekleyerek quiz çözmeye başlayabilirsin.'", "l10n.quizNotEnoughCardsDesc"),
        ("'Bu kelimenin anlamı nedir?'", "l10n.quizMeaningQuestion"),
        ("? 'Sonraki Soru'", "? l10n.quizNextQuestion"),
        (": 'Testi Tamamla'", ": l10n.quizComplete")
    ],
    'lib/features/decks/presentation/deck_detail_screen.dart': [
        ("'Deste başarıyla silindi'", "l10n.deckDeleted"),
        ("'Henüz kart yok'", "l10n.noCardsYet"),
        ("'Bu desteye henüz kart eklemedin. Alt kısımdaki bölümden yeni kartlar ekleyebilirsin.'", "l10n.noCardsYetDesc"),
        ("'Ön Yüz (İngilizce)'", "l10n.frontSideLabel"),
        ("'Örn: Apple'", "l10n.frontSideHint"),
        ("'Arka Yüz (Türkçe)'", "l10n.backSideLabel"),
        ("'Örn: Elma'", "l10n.backSideHint"),
        ("'Örnek Cümle (İsteğe bağlı)'", "l10n.exampleSentenceLabel"),
        ("'Kart Ekle'", "l10n.addCardButton")
    ],
    'lib/features/auth/presentation/screens/profile_screen.dart': [
        ("?? 'Kullanıcı'", "?? l10n.defaultUserName")
    ],
    'lib/features/auth/presentation/screens/flashcard_screen.dart': [
        ("'Tebrikler!'", "l10n.studyCompletedTitle"),
        ("'Bugünlük bu destedeki tüm kartları çalıştın.'", "l10n.studyCompletedDesc"),
        ("'Kartlara Dön'", "l10n.returnToCards"),
        ("'Bilmiyorum'", "l10n.studyDontKnow"),
        ("'Zor'", "l10n.studyHard"),
        ("'İyi'", "l10n.studyGood"),
        ("'Kolay'", "l10n.studyEasy"),
        ("'Örnek'", "l10n.studyExample")
    ]
}

for file_path, reps in replacements.items():
    if not os.path.exists(file_path):
        continue
    with open(file_path, 'r', encoding='utf-8') as f:
        content = f.read()
    
    for old, new in reps:
        content = content.replace(old, new)
        
    with open(file_path, 'w', encoding='utf-8') as f:
        f.write(content)

print("Replaced hardcoded strings in dart files.")
