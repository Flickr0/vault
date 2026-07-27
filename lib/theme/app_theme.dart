import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // ── Light Palette ──
  static const Color bg = Color(0xFFF4F2EE);
  static const Color surface = Color(0xFFECE8E1);
  static const Color card = Color(0xFFFFFFFF);
  static const Color elevatedCard = Color(0xFFF7F7F9);
  static const Color border = Color(0xFFE7E7EA);

  // ── Text (Light) ──
  static const Color textPrimary = Color(0xFF111111);
  static const Color textSecondary = Color(0xFF6B7280);

  // ── Light Surfaces ──
  static const Color secondarySurface = Color(0xFFF7F7F9);
  static const Color badgeBg = Color(0xFFF3F4F6);

  // ── Accent ──
  static const Color accent = Color(0xFFFF6B35);
  static const Color pressed = Color(0xFFE55A2B);
  static const Color lightAccent = Color(0xFFFF8A5C);

  // ── Status ──
  static const Color success = Color(0xFF3E7A52);
  static const Color successBg = Color(0xFFE8F5EB);
  static const Color error = Color(0xFFB65E5E);
  static const Color stars = Color(0xFFC79A2F);

  // ── Brand Glows ──
  static const Color glowGoogle = Color(0x144285F4);
  static const Color glowSpotify = Color(0x141DB954);
  static const Color glowNetflix = Color(0x14E50914);
  static const Color glowApple = Color(0x14A2AAAD);
  static const Color glowPaypal = Color(0x140070E0);
  static const Color glowGithub = Color(0x146E40C9);
  static const Color glowDiscord = Color(0x145865F2);
  static const Color glowDropbox = Color(0x140061FF);

  // ── Neutral Dark Palette ──
  static const Color bgDark = Color(0xFF0C0D12);
  static const Color bgDarkBottom = Color(0xFF12141B);
  static const Color surfaceDark = Color(0xFF161820);
  static const Color cardDark = Color(0xFF17181F);
  static const Color elevatedCardDark = Color(0xFF1C1D24);
  static const Color borderDark = Color(0xFF22252E);

  // ── Text (Dark) ──
  static const Color textPrimaryDark = Color(0xFFFFFFFF);
  static const Color textSecondaryDark = Color(0xFF6B7280);
  static const Color textPlaceholderDark = Color(0xFF4B5563);

  // ── Legacy Aliases ──
  static const Color bgLight = bg;
  static const Color surfaceLight = card;
  static const Color textPrimaryLight = textPrimary;
  static const Color textSecondaryLight = textSecondary;
  static const Color textPlaceholderLight = Color(0xFF8A8A8A);
  static const Color borderLight = border;
  static const Color pink = accent;
  static const Color purple = const Color(0xFF7C5CFF);
  static const Color blue = const Color(0xFF3B82F6);
  static const Color cyan = const Color(0xFF00CFFF);
  static const Color green = success;
  static const Color orange = accent;
  static const Color mango = accent;
  static const Color mint = success;
  static const Color yellow = const Color(0xFFFFC533);
  static const Color red = error;
}

class AppTheme {
  AppTheme._();

  static ThemeData light() {
    return ThemeData(
      brightness: Brightness.light,
      useMaterial3: false,
      scaffoldBackgroundColor: AppColors.bg,
      fontFamily: '.SF Pro Display',
      textTheme: const TextTheme(
        displayLarge: TextStyle(fontSize: 42, fontWeight: FontWeight.w700, letterSpacing: -1.5, color: AppColors.textPrimary),
        headlineMedium: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, letterSpacing: -0.5, color: AppColors.textPrimary),
        titleMedium: TextStyle(fontSize: 17, fontWeight: FontWeight.w600, letterSpacing: -0.3, color: AppColors.textPrimary),
        bodyLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.w400, letterSpacing: -0.1, color: AppColors.textPrimary),
        bodyMedium: TextStyle(fontSize: 15, fontWeight: FontWeight.w400, letterSpacing: -0.1, color: AppColors.textSecondary),
        labelLarge: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, letterSpacing: 0.1, color: AppColors.textPrimary),
        labelSmall: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, letterSpacing: 0.4, color: AppColors.textSecondary),
      ),
    );
  }

  static ThemeData dark() {
    return ThemeData(
      brightness: Brightness.dark,
      useMaterial3: false,
      scaffoldBackgroundColor: AppColors.bgDark,
      fontFamily: '.SF Pro Display',
      textTheme: const TextTheme(
        displayLarge: TextStyle(fontSize: 42, fontWeight: FontWeight.w700, letterSpacing: -1.5, color: AppColors.textPrimaryDark),
        headlineMedium: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, letterSpacing: -0.5, color: AppColors.textPrimaryDark),
        titleMedium: TextStyle(fontSize: 17, fontWeight: FontWeight.w600, letterSpacing: -0.3, color: AppColors.textPrimaryDark),
        bodyLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.w400, letterSpacing: -0.1, color: AppColors.textPrimaryDark),
        bodyMedium: TextStyle(fontSize: 15, fontWeight: FontWeight.w400, letterSpacing: -0.1, color: AppColors.textSecondaryDark),
        labelLarge: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, letterSpacing: 0.1, color: AppColors.textPrimaryDark),
        labelSmall: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, letterSpacing: 0.4, color: AppColors.textSecondaryDark),
      ),
    );
  }
}
