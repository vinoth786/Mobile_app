import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/theme/app_colors.dart';
import 'package:travluv/app/theme/app_tokens.dart';

abstract final class AppTheme {
  static final light = _build(AppColors.light);
  static final dark = _build(AppColors.dark);

  /// Urbanist has no Indic glyphs. For Tamil, Hindi, Kannada, Malayalam and
  /// Telugu the engine falls back to the platform fonts, which cover them all.
  static const _fontFamily = 'Urbanist';

  static TextTheme _textTheme(ColorScheme colors) {
    TextStyle style(double size, FontWeight weight, double height) => TextStyle(
      fontFamily: _fontFamily,
      fontSize: size,
      fontWeight: weight,
      height: height,
      color: colors.onSurface,
    );
    return TextTheme(
      displaySmall: style(34, FontWeight.w700, 1.15),
      headlineMedium: style(28, FontWeight.w700, 1.2),
      headlineSmall: style(24, FontWeight.w700, 1.25),
      titleLarge: style(20, FontWeight.w700, 1.3),
      titleMedium: style(17, FontWeight.w600, 1.35),
      titleSmall: style(15, FontWeight.w600, 1.35),
      bodyLarge: style(16, FontWeight.w500, 1.5),
      bodyMedium: style(15, FontWeight.w500, 1.45),
      bodySmall: style(
        13,
        FontWeight.w500,
        1.4,
      ).copyWith(color: colors.onSurfaceVariant),
      labelLarge: style(16, FontWeight.w700, 1.25),
      labelMedium: style(13, FontWeight.w600, 1.3),
      labelSmall: style(12, FontWeight.w600, 1.3),
    );
  }

  static ThemeData _build(ColorScheme colors) {
    final text = _textTheme(colors);
    const buttonShape = RoundedRectangleBorder(borderRadius: AppRadius.medium);
    const buttonSize = Size(64, 52);
    OutlineInputBorder inputBorder(Color color, [double width = 1]) =>
        OutlineInputBorder(
          borderRadius: AppRadius.medium,
          borderSide: BorderSide(color: color, width: width),
        );

    return ThemeData(
      colorScheme: colors,
      fontFamily: _fontFamily,
      textTheme: text,
      scaffoldBackgroundColor: colors.surface,
      appBarTheme: AppBarTheme(
        backgroundColor: colors.surface,
        foregroundColor: colors.onSurface,
        elevation: 0,
        scrolledUnderElevation: 1,
        titleTextStyle: text.titleLarge,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: buttonSize,
          shape: buttonShape,
          textStyle: text.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: buttonSize,
          shape: buttonShape,
          textStyle: text.labelLarge,
          side: BorderSide(color: colors.outline),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          shape: buttonShape,
          textStyle: text.labelLarge,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colors.surfaceContainerLow,
        contentPadding: const EdgeInsets.all(AppSpacing.lg),
        border: inputBorder(colors.outlineVariant),
        enabledBorder: inputBorder(colors.outlineVariant),
        focusedBorder: inputBorder(colors.primary, 2),
        errorBorder: inputBorder(colors.error),
        focusedErrorBorder: inputBorder(colors.error, 2),
      ),
      cardTheme: CardThemeData(
        color: colors.surfaceContainerLow,
        elevation: 0,
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.medium,
          side: BorderSide(color: colors.outlineVariant),
        ),
      ),
      chipTheme: ChipThemeData(
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.small),
        side: BorderSide(color: colors.outlineVariant),
        labelStyle: text.labelMedium,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: colors.surfaceContainerLow,
        showDragHandle: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: AppRadius.lg),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: colors.surfaceContainerLow,
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.large),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: colors.surfaceContainerLow,
        indicatorColor: colors.primaryContainer,
        labelTextStyle: WidgetStatePropertyAll(text.labelSmall),
      ),
      snackBarTheme: const SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
      ),
      dividerTheme: DividerThemeData(color: colors.outlineVariant, space: 1),
    );
  }
}
