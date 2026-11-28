import 'package:flutter/material.dart';

final ValueNotifier<ThemeMode> themeModeNotifier = ValueNotifier(ThemeMode.light);

class AppColors {
  // Light Mode Colors
  static const Color backgroundLight = Color(0xFFF8FAFC);
  static const Color cardLight = Colors.white;
  static const Color borderLight = Color(0xFFE2E8F0);
  static const Color dividerLight = Color(0xFFF1F5F9);
  static const Color textPrimaryLight = Color(0xFF0F172A);
  static const Color textSecondaryLight = Color(0xFF64748B);
  static const Color textMutedLight = Color(0xFF94A3B8);
  static const Color activePillLight = Color(0xFFE0EDFE);

  // Dark Mode Colors
  static const Color backgroundDark = Color(0xFF0F172A);
  static const Color cardDark = Color(0xFF1E293B);
  static const Color borderDark = Color(0xFF334155);
  static const Color dividerDark = Color(0xFF334155);
  static const Color textPrimaryDark = Color(0xFFF8FAFC);
  static const Color textSecondaryDark = Color(0xFF94A3B8);
  static const Color textMutedDark = Color(0xFF64748B);
  static const Color activePillDark = Color(0xFF1E3A8A);

  // Brand & Accent Colors
  static const Color primary = Color(0xFF2563EB);
  static const Color primaryDark = Color(0xFF1D4ED8);
  static const Color primaryLight = Color(0xFFEFF6FF);

  // Priority Colors
  static const Color priorityHighBg = Color(0xFFFEE2E2);
  static const Color priorityHighText = Color(0xFFDC2626);

  static const Color priorityMedBg = Color(0xFFFEF3C7);
  static const Color priorityMedText = Color(0xFFD97706);

  static const Color priorityLowBg = Color(0xFFDCFCE7);
  static const Color priorityLowText = Color(0xFF16A34A);

  // Dark Mode Priority Bg
  static const Color priorityHighBgDark = Color(0xFF450A0A);
  static const Color priorityHighTextDark = Color(0xFFF87171);
  static const Color priorityMedBgDark = Color(0xFF451A03);
  static const Color priorityMedTextDark = Color(0xFFFBBF24);
  static const Color priorityLowBgDark = Color(0xFF052E16);
  static const Color priorityLowTextDark = Color(0xFF4ADE80);

  // Course Accents
  static const Color courseBlueBg = Color(0xFFEFF6FF);
  static const Color courseBlueText = Color(0xFF2563EB);
  static const Color courseAmberBg = Color(0xFFFEF3C7);
  static const Color courseAmberText = Color(0xFFD97706);
  static const Color courseGreenBg = Color(0xFFDCFCE7);
  static const Color courseGreenText = Color(0xFF16A34A);

  // Dynamic getters based on BuildContext
  static bool isDark(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark;

  static Color background(BuildContext context) =>
      isDark(context) ? backgroundDark : backgroundLight;

  static Color card(BuildContext context) =>
      isDark(context) ? cardDark : cardLight;

  static Color border(BuildContext context) =>
      isDark(context) ? borderDark : borderLight;

  static Color divider(BuildContext context) =>
      isDark(context) ? dividerDark : dividerLight;

  static Color textPrimary(BuildContext context) =>
      isDark(context) ? textPrimaryDark : textPrimaryLight;

  static Color textSecondary(BuildContext context) =>
      isDark(context) ? textSecondaryDark : textSecondaryLight;

  static Color textMuted(BuildContext context) =>
      isDark(context) ? textMutedDark : textMutedLight;

  static Color activePill(BuildContext context) =>
      isDark(context) ? activePillDark : activePillLight;

  static Color iconBoxBg(BuildContext context) =>
      isDark(context) ? const Color(0xFF1E3A8A).withValues(alpha: 0.4) : primaryLight;
}

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.backgroundLight,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: Brightness.light,
        surface: AppColors.cardLight,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        iconTheme: IconThemeData(color: AppColors.textPrimaryLight),
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.backgroundDark,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: Brightness.dark,
        surface: AppColors.cardDark,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        iconTheme: IconThemeData(color: AppColors.textPrimaryDark),
      ),
    );
  }
}
