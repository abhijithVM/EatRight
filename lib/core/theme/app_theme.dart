import 'package:material_ui/material_ui.dart';

abstract final class AppColors {
  static const forest = Color(0xFF285B3F);
  static const leaf = Color(0xFF5A8F54);
  static const cream = Color(0xFFFFF9E9);
  static const ink = Color(0xFF25352B);
}

abstract final class AppTheme {
  static final light = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.forest,
      surface: AppColors.cream,
    ),
    scaffoldBackgroundColor: AppColors.cream,
    fontFamily: 'Arial',
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white.withValues(alpha: .82),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Color(0xFFE8E9DD)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.leaf, width: 1.5),
      ),
      hintStyle: const TextStyle(color: Color(0xFF9A9F96)),
    ),
  );
}
