import 'package:flutter/material.dart';

/// Uygulamanın renk paleti - App icon'dan (#6C5CE7) türetilmiştir
class AppColors {
  AppColors._();

  // Ana Renkler (Mor/Lila teması - icon'dan)
  static const Color primary = Color(0xFF6C5CE7);
  static const Color primaryLight = Color(0xFF9D4EDD);
  static const Color primaryDark = Color(0xFF5A4BD1);
  static const Color secondary = Color(0xFFE0AAFF);
  static const Color accent = Color(0xFFA29BFE);

  // Arka Plan Renkleri
  static const Color background = Color(0xFFF8F9FA);
  static const Color surface = Colors.white;
  static const Color surfaceVariant = Color(0xFFFAFAFC);

  // Metin Renkleri
  static const Color textPrimary = Color(0xFF2D3436);
  static const Color textSecondary = Color(0xFF636E72);
  static const Color textHint = Color(0xFFB2BEC3);

  // Durum Renkleri
  static const Color error = Color(0xFFD63031);
  static const Color success = Color(0xFF00B894);
  static const Color warning = Color(0xFFFDAA5D);
  static const Color info = Color(0xFF0984E3);

  // Streak Renkleri
  static const Color streakActive = Color(0xFFFF9F43);
  static const Color streakInactive = Color(0xFFE8E8E8);

  // Kart Renkleri
  static const Color cardBorder = Color(0xFFEEEEEE);
  static const Color cardShadow = Color(0x08000000);

  // Doğru/Yanlış Renkleri (Quiz)
  static const Color correct = Color(0xFF00B894);
  static const Color correctBg = Color(0xFFF0FFF4);
  static const Color incorrect = Color(0xFFD63031);
  static const Color incorrectBg = Color(0xFFFFF0F0);
}