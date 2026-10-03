import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mem_lingua/core/constants/app_colors.dart';
import 'package:mem_lingua/features/auth/data/auth_service.dart';
import 'package:mem_lingua/features/auth/presentation/screens/flashcard_screen.dart';
import 'package:mem_lingua/features/auth/presentation/screens/login_screen.dart';
import 'package:mem_lingua/features/auth/presentation/screens/profile_screen.dart';
import 'package:mem_lingua/features/auth/presentation/screens/settings_screen.dart';
import 'package:mem_lingua/features/decks/data/deck_providers.dart';
import 'package:mem_lingua/features/decks/presentation/add_deck_screen.dart';
import 'package:mem_lingua/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:mem_lingua/features/study/presentation/screens/quiz_screen.dart';

/// ===========================================================================
/// ANA SAYFA KABUĞU (HOME SCREEN CONTAINER & BOTTOM NAVIGATION BAR)
/// ===========================================================================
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
      const HomeContentTab(),
      const DeckManagementScreen(),
      const SettingsScreen(),
    ];

    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppColors.surfaceVariant,
      body: screens[currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 20,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: currentIndex,
          onTap: (index) {
            setState(() {
              currentIndex = index;
            });
          },
          selectedItemColor: AppColors.primary,
          unselectedItemColor: Colors.grey[400],
          backgroundColor: Colors.transparent,
          elevation: 0,
          type: BottomNavigationBarType.fixed,
          selectedLabelStyle: GoogleFonts.poppins(
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
          unselectedLabelStyle: GoogleFonts.poppins(
            fontSize: 11,
            fontWeight: FontWeight.w500,
          ),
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

  /// Streak hesaplama algoritması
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
    final authService = AuthService();
    final l10n = AppLocalizations.of(context)!;
    final userName = authService.currentUser?.displayName ?? 'Kullanıcı';
    final statsAsync = ref.watch(userStatsProvider);

    int currentStepInWeek = ((_streakDays - 1) % 7) + 1;

    return Scaffold(
      backgroundColor: AppColors.surfaceVariant,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.appName,
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColors.primary,
              ),
            ),
          ],
        ),
        actions: [
          // Profil butonu
          IconButton(
            icon: CircleAvatar(
              radius: 16,
              backgroundColor: AppColors.primary.withValues(alpha: 0.1),
              child: Text(
                userName.isNotEmpty ? userName[0].toUpperCase() : 'U',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                ),
              ),
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProfileScreen()),
              );
            },
          ),
          // Çıkış butonu
          IconButton(
            icon: Icon(Icons.logout_rounded, color: Colors.grey[500], size: 22),
            onPressed: () async {
              await authService.signOut();
              if (context.mounted) {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const LoginScreen(),
                  ),
                  (route) => false,
                );
              }
            },
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ===============================================================
            // STREAK KARTI
            // ===============================================================
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppColors.primary,
                    AppColors.primary.withValues(alpha: 0.85),
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.25),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text('🔥', style: TextStyle(fontSize: 24)),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '$_streakDays ${l10n.streakDayLabel}',
                              style: GoogleFonts.poppins(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              l10n.streakMotivation,
                              style: GoogleFonts.poppins(
                                fontSize: 11,
                                color: Colors.white70,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  // Haftalık çemberler
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildStreakCircle(dayIndex: 1, currentStep: currentStepInWeek),
                      _buildLine(isCompleted: currentStepInWeek > 1),
                      _buildStreakCircle(dayIndex: 2, currentStep: currentStepInWeek),
                      _buildLine(isCompleted: currentStepInWeek > 2),
                      _buildStreakCircle(dayIndex: 3, currentStep: currentStepInWeek),
                      _buildLine(isCompleted: currentStepInWeek > 3),
                      _buildStreakCircle(dayIndex: 4, currentStep: currentStepInWeek),
                      _buildLine(isCompleted: currentStepInWeek > 4),
                      _buildStreakCircle(dayIndex: 5, currentStep: currentStepInWeek),
                      _buildLine(isCompleted: currentStepInWeek > 5),
                      _buildStreakCircle(dayIndex: 6, currentStep: currentStepInWeek),
                      _buildLine(isCompleted: currentStepInWeek > 6),
                      _buildTrophyCircle(
                        isCompleted: currentStepInWeek == 7 || _streakDays % 7 == 0,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // ===============================================================
            // İSTATİSTİK KARTLARI
            // ===============================================================
            statsAsync.when(
              data: (stats) {
                final totalCards = stats['total_cards'] as int? ?? 0;
                final learnedCards = stats['learned_cards'] as int? ?? 0;
                final quizzes = stats['total_quizzes_taken'] as int? ?? 0;

                return Row(
                  children: [
                    Expanded(
                      child: _buildMiniStatCard(
                        icon: Icons.style_rounded,
                        value: '$totalCards',
                        label: l10n.learnedWordsTitle,
                        color: AppColors.info,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildMiniStatCard(
                        icon: Icons.check_circle_outline_rounded,
                        value: '$learnedCards',
                        label: l10n.streakTitle,
                        color: AppColors.success,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildMiniStatCard(
                        icon: Icons.quiz_outlined,
                        value: '$quizzes',
                        label: l10n.solveQuizTitle,
                        color: AppColors.warning,
                      ),
                    ),
                  ],
                );
              },
              loading: () => const SizedBox(
                height: 80,
                child: Center(child: CircularProgressIndicator()),
              ),
              error: (_, __) => const SizedBox.shrink(),
            ),
            const SizedBox(height: 24),

            // ===============================================================
            // GÜNLÜK HEDEF KARTI
            // ===============================================================
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.cardBorder),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.flag_rounded,
                              color: AppColors.primary, size: 20),
                          const SizedBox(width: 8),
                          Text(
                            l10n.dailyGoalTitle,
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        '0 / 10',
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: 0.0,
                      backgroundColor: Colors.grey.shade100,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                          AppColors.primary),
                      minHeight: 6,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // ===============================================================
            // ÇALIŞMA ALANI BAŞLIĞI
            // ===============================================================
            Text(
              l10n.workspaceTitle,
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 12),

            // Flashcard kartları çalış
            _buildActionTile(
              context: context,
              title: l10n.myDeckListTitle,
              subtitle: l10n.myDeckSubtitle,
              icon: Icons.style_outlined,
              color: AppColors.primary,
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

            // Quiz çöz
            _buildActionTile(
              context: context,
              title: l10n.solveQuizTitle,
              subtitle: l10n.solveQuizSubtitle,
              icon: Icons.quiz_outlined,
              color: AppColors.warning,
              onTap: () {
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

  Widget _buildMiniStatCard({
    required IconData icon,
    required String value,
    required String label,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(height: 8),
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 10,
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildStreakCircle({required int dayIndex, required int currentStep}) {
    bool isDone = dayIndex <= currentStep;
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        color: isDone ? Colors.white : Colors.white.withValues(alpha: 0.2),
        shape: BoxShape.circle,
      ),
      child: Icon(
        Icons.check,
        size: 14,
        color: isDone ? AppColors.primary : Colors.transparent,
      ),
    );
  }

  Widget _buildLine({required bool isCompleted}) {
    return Expanded(
      child: Container(
        height: 2,
        color: isCompleted ? Colors.white : Colors.white.withValues(alpha: 0.2),
      ),
    );
  }

  Widget _buildTrophyCircle({required bool isCompleted}) {
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        color: isCompleted ? Colors.white : Colors.white.withValues(alpha: 0.2),
        shape: BoxShape.circle,
      ),
      child: Icon(
        Icons.emoji_events,
        size: 14,
        color: isCompleted ? AppColors.streakActive : Colors.white54,
      ),
    );
  }

  Widget _buildActionTile({
    required BuildContext context,
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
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
          border: Border.all(color: AppColors.cardBorder),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 24),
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
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: AppColors.textHint,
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
