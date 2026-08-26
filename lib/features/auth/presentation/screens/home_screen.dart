import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mem_lingua/features/auth/data/auth_service.dart';
import 'package:mem_lingua/features/auth/presentation/screens/flashcard_screen.dart'; // Flashcard ekranı importu eklendi
import 'package:mem_lingua/features/auth/presentation/screens/login_screen.dart';
import 'package:mem_lingua/features/decks/presentation/deck_list_screen.dart';
import 'package:mem_lingua/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:mem_lingua/features/study/presentation/screens/quiz_screen.dart';

/// ===========================================================================
/// ANA SAYFA KABUĞU (HOME SCREEN CONTAINER & BOTTOM NAVIGATION BAR)
/// ===========================================================================
/// Uygulamanın iskeletini oluşturur; alt menüyle sekmeler arası geçişi sağlar.
class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = [
      const HomeContentTab(), // 0. İndeks: Dashboard ve döngüsel streak kartı
      const DeckListScreen(), // 1. İndeks: Klasörler / Desteler
      const SettingsTabPlaceholder(), // 2. İndeks: Ayarlar sekmesi
    ];

    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFC),
      body: screens[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        selectedItemColor: const Color(0xFF6C5CE7),
        unselectedItemColor: Colors.grey[400],
        backgroundColor: Colors.white,
        elevation: 10,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.home_rounded),
            label: l10n.homeMenu,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.folder_rounded),
            label: l10n.decksMenu,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.settings_rounded),
            label: l10n.settingsMenu,
          ),
        ],
      ),
    );
  }
}

/// ===========================================================================
/// ANA SAYFA İÇERİK SEKMESİ (DASHBOARD)
/// ===========================================================================
class HomeContentTab extends ConsumerStatefulWidget {
  const HomeContentTab({super.key});

  @override
  ConsumerState<HomeContentTab> createState() => _HomeContentTabState();
}

class _HomeContentTabState extends ConsumerState<HomeContentTab> {
  int _streakDays = 1;

  @override
  void initState() {
    super.initState();
    _calculateStreak();
  }

  /// -------------------------------------------------------------------------
  /// SAAT 00:00 / TARİH BAZLI OTOMATİK STREAK & SIFIRLAMA ALGORİTMASI
  /// -------------------------------------------------------------------------
  Future<void> _calculateStreak() async {
    final prefs = await SharedPreferences.getInstance();
    final String? lastLoginDateStr = prefs.getString('last_login_date');
    int currentStreak = prefs.getInt('user_streak') ?? 1;

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    if (lastLoginDateStr != null) {
      final lastLoginDate = DateTime.parse(lastLoginDateStr);
      final lastLoginDay = DateTime(
        lastLoginDate.year,
        lastLoginDate.month,
        lastLoginDate.day,
      );

      final difference = today.difference(lastLoginDay).inDays;

      if (difference == 1) {
        currentStreak++;
        await prefs.setInt('user_streak', currentStreak);
        await prefs.setString('last_login_date', today.toIso8601String());
      } else if (difference > 1) {
        currentStreak = 1;
        await prefs.setInt('user_streak', currentStreak);
        await prefs.setString('last_login_date', today.toIso8601String());
      }
    } else {
      await prefs.setInt('user_streak', 1);
      await prefs.setString('last_login_date', today.toIso8601String());
    }

    if (mounted) {
      setState(() {
        _streakDays = prefs.getInt('user_streak') ?? 1;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = const Color(0xFF6C5CE7);
    final authService = AuthService();
    final l10n = AppLocalizations.of(context)!;

    int currentStepInWeek = ((_streakDays - 1) % 7) + 1;

    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          l10n.appName,
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.logout_rounded, color: Colors.grey[600], size: 22),
            onPressed: () async {
              await authService.signOut();
              if (context.mounted) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                );
              }
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ===============================================================
            // DÖNGÜSEL HAFTALIK ÇEMBERLERLE STREAK KARTI (L10N UYUMLU)
            // ===============================================================
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.grey.shade100),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.02),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Text('🔥', style: TextStyle(fontSize: 22)),
                      const SizedBox(width: 8),
                      Text(
                        '$_streakDays ${l10n.streakDayLabel}', // L10n dil desteği
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    l10n.streakMotivation, // L10n dil desteği
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: Colors.grey[500],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Döngüsel Haftalık İlerleme Çubuğu ve Çemberler
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildStreakCircle(
                        dayIndex: 1,
                        currentStep: currentStepInWeek,
                      ),
                      _buildLine(isCompleted: currentStepInWeek > 1),
                      _buildStreakCircle(
                        dayIndex: 2,
                        currentStep: currentStepInWeek,
                      ),
                      _buildLine(isCompleted: currentStepInWeek > 2),
                      _buildStreakCircle(
                        dayIndex: 3,
                        currentStep: currentStepInWeek,
                      ),
                      _buildLine(isCompleted: currentStepInWeek > 3),
                      _buildStreakCircle(
                        dayIndex: 4,
                        currentStep: currentStepInWeek,
                      ),
                      _buildLine(isCompleted: currentStepInWeek > 4),
                      _buildStreakCircle(
                        dayIndex: 5,
                        currentStep: currentStepInWeek,
                      ),
                      _buildLine(isCompleted: currentStepInWeek > 5),
                      _buildStreakCircle(
                        dayIndex: 6,
                        currentStep: currentStepInWeek,
                      ),
                      _buildLine(isCompleted: currentStepInWeek > 6),
                      _buildTrophyCircle(
                        isCompleted:
                            currentStepInWeek == 7 || _streakDays % 7 == 0,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // GÜNLÜK HEDEF KARTI
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.grey.shade100),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        l10n.dailyGoalTitle,
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                      Text(
                        '',
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: primaryColor,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: 0.4,
                      backgroundColor: Colors.grey.shade100,
                      valueColor: AlwaysStoppedAnimation<Color>(primaryColor),
                      minHeight: 6,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),

            // ÇALIŞMA ALANI BAŞLIĞI
            Text(
              l10n.workspaceTitle,
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 16),

            // AKSİYON KARTLARI (Flashcard Ekranına Yönlendirme Entegre Edildi)
            _buildActionTile(
              context: context,
              title: l10n.myDeckListTitle,
              subtitle: l10n.myDeckSubtitle,
              icon: Icons.style_outlined,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const FlashcardScreen(),
                  ),
                );
              },
            ),
            const SizedBox(height: 12),
            _buildActionTile(
              context: context,
              title: l10n.solveQuizTitle,
              subtitle: l10n.solveQuizSubtitle,
              icon: Icons.quiz_outlined,
              onTap: () {
                // Tıklandığında doğrudan Quiz ekranına yönlendir
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const QuizScreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStreakCircle({required int dayIndex, required int currentStep}) {
    bool isDone = dayIndex <= currentStep;
    return Container(
      width: 30,
      height: 30,
      decoration: BoxDecoration(
        color: isDone ? const Color(0xFFFF9F43) : Colors.grey.shade200,
        shape: BoxShape.circle,
      ),
      child: Icon(
        Icons.check,
        size: 14,
        color: isDone ? Colors.white : Colors.transparent,
      ),
    );
  }

  Widget _buildLine({required bool isCompleted}) {
    return Expanded(
      child: Container(
        height: 3,
        color: isCompleted ? const Color(0xFFFF9F43) : Colors.grey.shade200,
      ),
    );
  }

  Widget _buildTrophyCircle({required bool isCompleted}) {
    return Container(
      width: 30,
      height: 30,
      decoration: BoxDecoration(
        color: isCompleted ? const Color(0xFFFF9F43) : Colors.grey.shade200,
        shape: BoxShape.circle,
      ),
      child: Icon(
        Icons.emoji_events,
        size: 14,
        color: isCompleted ? Colors.white : Colors.grey[400],
      ),
    );
  }

  Widget _buildActionTile({
    required BuildContext context,
    required String title,
    required String subtitle,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade100),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFF6C5CE7).withOpacity(0.06),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: const Color(0xFF6C5CE7), size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: Colors.grey[400],
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 14,
              color: Colors.grey[300],
            ),
          ],
        ),
      ),
    );
  }
}

class SettingsTabPlaceholder extends StatelessWidget {
  const SettingsTabPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsMenu)),
      body: Center(child: Text(l10n.comingSoon)),
    );
  }
}
