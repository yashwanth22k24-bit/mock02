import 'package:material_ui/material_ui.dart';

class AppColors {
  // Playful palette
  static const Color skyTop = Color(0xFF7ED8FF);
  static const Color skyBottom = Color(0xFFFFF3C4);
  static const Color sunshine = Color(0xFFFFD54F);
  static const Color coral = Color(0xFFFF7A7A);
  static const Color mint = Color(0xFF6EE7B7);
  static const Color purple = Color(0xFFA78BFA);
  static const Color ocean = Color(0xFF60A5FA);
  static const Color pink = Color(0xFFF9A8D4);
  static const Color orange = Color(0xFFFFB86B);
  static const Color leaf = Color(0xFF4ADE80);
  static const Color deepPurple = Color(0xFF6D4CC2);
  static const Color ink = Color(0xFF3D2C5E);
  static const Color cream = Color(0xFFFFFBF2);

  static const LinearGradient rainbow = LinearGradient(
    colors: [
      Color(0xFFFF6B6B),
      Color(0xFFFFB86B),
      Color(0xFFFFE66D),
      Color(0xFF7EE08A),
      Color(0xFF7DD3FC),
      Color(0xFFA78BFA),
      Color(0xFFF9A8D4),
    ],
  );

  static const LinearGradient sunsetSky = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFF8EDBFF),
      Color(0xFFBEEBFF),
      Color(0xFFFFF0C9),
      Color(0xFFFFD6A5),
    ],
    stops: [0.0, 0.35, 0.7, 1.0],
  );

  static const LinearGradient magicSky = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF9BE7FF),
      Color(0xFFC7B8FF),
      Color(0xFFFFD1E8),
      Color(0xFFFFF1C1),
    ],
  );
}

class AppTheme {
  static ThemeData get light {
    final base = ThemeData(
      useMaterial3: true,
      fontFamily: 'Roboto',
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.purple,
        primary: AppColors.deepPurple,
        surface: AppColors.cream,
      ),
    );
    return base.copyWith(
      scaffoldBackgroundColor: Colors.transparent,
      textTheme: base.textTheme.copyWith(
        headlineLarge: base.textTheme.headlineLarge?.copyWith(
          fontWeight: FontWeight.w800,
          color: AppColors.ink,
          letterSpacing: 0.5,
        ),
        headlineMedium: base.textTheme.headlineMedium?.copyWith(
          fontWeight: FontWeight.w800,
          color: AppColors.ink,
        ),
        titleLarge: base.textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w800,
          color: AppColors.ink,
        ),
        titleMedium: base.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w700,
          color: AppColors.ink,
        ),
        bodyLarge: base.textTheme.bodyLarge?.copyWith(
          color: AppColors.ink.withValues(alpha: 0.85),
          fontWeight: FontWeight.w500,
        ),
        bodyMedium: base.textTheme.bodyMedium?.copyWith(
          color: AppColors.ink.withValues(alpha: 0.8),
        ),
      ),
    );
  }
}

