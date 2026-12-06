import 'package:flutter/material.dart';

/// Colour tokens and shared theme for UniMate.
///
/// The palette mirrors the reference designs: a warm burnt-orange brand colour,
/// a deep charcoal panel for hero cards, and soft neutral surfaces.
class AppTheme {
  AppTheme._();

  // Brand palette
  static const Color warmOrange = Color(0xFFC2410C);
  static const Color orangeLight = Color(0xFFF97316);
  static const Color amber = Color(0xFFF5A623);
  static const Color darkPanel = Color(0xFF26333E);

  // Light surfaces
  static const Color lightBackground = Color(0xFFF4F6F8);
  static const Color lightCard = Color(0xFFFFFFFF);
  static const Color lightDivider = Color(0xFFE7EAEE);
  static const Color ink = Color(0xFF263238);
  static const Color muted = Color(0xFF8A94A6);
  static const Color softSurface = Color(0xFFF4F5F7);

  // Dark surfaces
  static const Color darkBackground = Color(0xFF111820);
  static const Color darkCard = Color(0xFF1C2530);
  static const Color darkDivider = Color(0xFF2B3745);
  static const Color darkMuted = Color(0xFF9AA6B5);
  static const Color darkSoft = Color(0xFF25303C);

  // Course / category accents
  static const Color blue = Color(0xFF2F80ED);
  static const Color red = Color(0xFFEB5757);
  static const Color orange = Color(0xFFF2994A);
  static const Color teal = Color(0xFF1FAE9A);
  static const Color purple = Color(0xFF9B51E0);
  static const Color navy = Color(0xFF34495E);
  static const Color green = Color(0xFF27AE60);
  static const Color gold = Color(0xFFF2C94C);

  // Semantic aliases
  static const Color success = green;
  static const Color danger = red;
  static const Color info = blue;
  static const Color warning = amber;

  static final ThemeData lightTheme = _buildTheme(Brightness.light);
  static final ThemeData darkTheme = _buildTheme(Brightness.dark);

  static ThemeData _buildTheme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final background = isDark ? darkBackground : lightBackground;
    final card = isDark ? darkCard : lightCard;
    final divider = isDark ? darkDivider : lightDivider;
    final bodyColor = isDark ? const Color(0xFFF2F5F9) : ink;
    final secondaryText = isDark ? darkMuted : muted;
    final primary = isDark ? orangeLight : warmOrange;

    final colorScheme =
        ColorScheme.fromSeed(
          seedColor: warmOrange,
          brightness: brightness,
        ).copyWith(
          primary: primary,
          onPrimary: Colors.white,
          secondary: amber,
          surface: background,
          onSurface: bodyColor,
          error: danger,
          onError: Colors.white,
          outline: divider,
          surfaceContainerHighest: isDark ? darkSoft : softSurface,
        );

    OutlineInputBorder border(Color color, [double width = 1]) {
      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: color, width: width),
      );
    }

    return ThemeData(
      useMaterial3: true,
      fontFamily: 'Cairo',
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: background,
      canvasColor: background,
      cardColor: card,
      dividerColor: divider,
      primaryColor: primary,
      splashColor: primary.withValues(alpha: 0.06),
      highlightColor: primary.withValues(alpha: 0.03),
      textTheme: TextTheme(
        bodyLarge: TextStyle(
          fontFamily: 'Cairo',
          color: bodyColor,
          fontSize: 14,
        ),
        bodyMedium: TextStyle(
          fontFamily: 'Cairo',
          color: secondaryText,
          fontSize: 13,
        ),
        titleMedium: TextStyle(
          fontFamily: 'Cairo',
          color: bodyColor,
          fontWeight: FontWeight.w700,
        ),
        titleLarge: TextStyle(
          fontFamily: 'Cairo',
          color: bodyColor,
          fontWeight: FontWeight.w700,
        ),
      ),
      iconTheme: IconThemeData(color: bodyColor),
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        foregroundColor: bodyColor,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        surfaceTintColor: Colors.transparent,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: card,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 16,
        ),
        hintStyle: TextStyle(
          color: secondaryText.withValues(alpha: 0.8),
          fontWeight: FontWeight.w400,
          fontSize: 14,
        ),
        labelStyle: TextStyle(color: bodyColor, fontWeight: FontWeight.w600),
        prefixIconColor: secondaryText,
        suffixIconColor: secondaryText,
        errorStyle: const TextStyle(
          fontFamily: 'Cairo',
          color: danger,
          fontSize: 11.5,
          fontWeight: FontWeight.w500,
        ),
        border: border(divider),
        enabledBorder: border(divider),
        focusedBorder: border(primary, 1.4),
        errorBorder: border(danger),
        focusedErrorBorder: border(danger, 1.4),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          elevation: 0,
          minimumSize: const Size.fromHeight(54),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: const TextStyle(
            fontFamily: 'Cairo',
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: primary,
          textStyle: const TextStyle(
            fontFamily: 'Cairo',
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: darkPanel,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        contentTextStyle: const TextStyle(
          fontFamily: 'Cairo',
          fontWeight: FontWeight.w600,
          color: Colors.white,
          fontSize: 13,
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: card,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
      ),
      dividerTheme: DividerThemeData(color: divider, thickness: 1, space: 1),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: primary,
        selectionColor: primary.withValues(alpha: 0.2),
        selectionHandleColor: primary,
      ),
    );
  }
}
