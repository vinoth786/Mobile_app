import 'package:material_ui/material_ui.dart';

abstract final class AppColors {
  // Brand
  static const dustyPurple = Color(0xFF6B587C);
  static const warmCoral = Color(0xFFF26B4F);
  static const softCream = Color(0xFFFFF8ED);
  static const mutedGold = Color(0xFFE9B65A);

  // Neutrals tinted with the brand purple
  static const ink = Color(0xFF2A2131);
  static const inkMuted = Color(0xFF6A6071);
  static const outline = Color(0xFFDDD3DC);
  static const night = Color(0xFF1A151F);
  static const nightRaised = Color(0xFF27202E);

  static const success = Color(0xFF2E7D5B);
  static const danger = Color(0xFFB3261E);

  static const light = ColorScheme(
    brightness: Brightness.light,
    primary: dustyPurple,
    onPrimary: Colors.white,
    primaryContainer: Color(0xFFEDE4F2),
    onPrimaryContainer: ink,
    // White on coral is only 3:1, below the 4.5:1 needed for button labels,
    // so coral always carries dark text.
    secondary: warmCoral,
    onSecondary: ink,
    secondaryContainer: Color(0xFFFFE1D9),
    onSecondaryContainer: ink,
    tertiary: mutedGold,
    onTertiary: ink,
    tertiaryContainer: Color(0xFFFBEBCB),
    onTertiaryContainer: ink,
    error: danger,
    onError: Colors.white,
    surface: softCream,
    onSurface: ink,
    onSurfaceVariant: inkMuted,
    surfaceContainerLowest: Colors.white,
    surfaceContainerLow: Colors.white,
    surfaceContainer: Color(0xFFFBF1E4),
    surfaceContainerHigh: Color(0xFFF6EADC),
    surfaceContainerHighest: Color(0xFFF0E3D5),
    outline: Color(0xFF8D8292),
    outlineVariant: outline,
  );

  static const dark = ColorScheme(
    brightness: Brightness.dark,
    primary: Color(0xFFCDB8DE),
    onPrimary: ink,
    primaryContainer: Color(0xFF4F4060),
    onPrimaryContainer: Color(0xFFF2E8F8),
    secondary: Color(0xFFFF8B72),
    onSecondary: ink,
    secondaryContainer: Color(0xFF6B2E20),
    onSecondaryContainer: Color(0xFFFFE1D9),
    tertiary: mutedGold,
    onTertiary: ink,
    tertiaryContainer: Color(0xFF5C4414),
    onTertiaryContainer: Color(0xFFFBEBCB),
    error: Color(0xFFFFB4AB),
    onError: Color(0xFF690005),
    surface: night,
    onSurface: Color(0xFFF3EAF3),
    onSurfaceVariant: Color(0xFFC9BECD),
    surfaceContainerLowest: Color(0xFF141018),
    surfaceContainerLow: nightRaised,
    surfaceContainer: nightRaised,
    surfaceContainerHigh: Color(0xFF332A3B),
    surfaceContainerHighest: Color(0xFF3F3548),
    outline: Color(0xFF978C9C),
    outlineVariant: Color(0xFF4A4052),
  );
}
