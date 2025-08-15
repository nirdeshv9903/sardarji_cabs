import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

class AppThemes {
  // Light Theme - Enhanced for UGO2 branding with sophisticated styling
  static ThemeData applicationDefaultTheme(BuildContext context) {
    ThemeData originalTheme = ThemeData.light();
    const String fontFamily = 'NotoSans';
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      primaryColor: AppColors.primary,
      primaryColorLight: AppColors.primaryLight,
      primaryColorDark: AppColors.primaryDark,
      scaffoldBackgroundColor: AppColors.backgroundPrimary,
      disabledColor: AppColors.greyHintColor,
      fontFamily: GoogleFonts.notoSans().fontFamily,
      shadowColor: AppColors.shadowColor,
      hintColor: AppColors.textMuted,
      dividerColor: AppColors.dividerColor,
      splashColor: AppColors.primary.withAlpha((0.3 * 255).toInt()),
      textSelectionTheme: TextSelectionThemeData(
        selectionColor: AppColors.textSelectionColor,
        selectionHandleColor: AppColors.primary,
      ),
      unselectedWidgetColor: AppColors.textSecondary,
      appBarTheme: const AppBarTheme(
        color: AppColors.backgroundSecondary,
        surfaceTintColor: AppColors.primary,
        elevation: 0,
        shadowColor: AppColors.shadowColor,
        titleTextStyle: TextStyle(
          color: AppColors.textPrimary,
          fontSize: 24,
          fontFamily: fontFamily,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
        iconTheme: IconThemeData(color: AppColors.primary, size: 24),
        actionsIconTheme: IconThemeData(color: AppColors.primary, size: 24),
      ),
      dialogTheme: const DialogThemeData(
        backgroundColor: AppColors.backgroundSecondary,
        elevation: 8,
        shadowColor: AppColors.shadowColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
        titleTextStyle: TextStyle(
          color: AppColors.textPrimary,
          fontSize: 18,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.3,
        ),
      ),
      buttonTheme: originalTheme.buttonTheme.copyWith(
        buttonColor: AppColors.buttonColor,
        textTheme: ButtonTextTheme.accent,
        minWidth: 30,
        splashColor: AppColors.primaryLight,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      snackBarTheme: const SnackBarThemeData(
        backgroundColor: AppColors.backgroundSecondary,
        actionTextColor: AppColors.primary,
        contentTextStyle: TextStyle(color: AppColors.textPrimary),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
        ),
      ),
      textTheme: GoogleFonts.notoSansTextTheme(originalTheme.textTheme.copyWith(
        titleLarge: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: 16,
          fontFamily: fontFamily,
          color: AppColors.textPrimary,
          letterSpacing: 0.2,
        ),
        titleMedium: const TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 16,
          fontFamily: fontFamily,
          color: AppColors.textPrimary,
          letterSpacing: 0.1,
        ),
        titleSmall: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w300,
          fontFamily: fontFamily,
          color: AppColors.textSecondary,
          letterSpacing: 0.1,
        ),
        bodyLarge: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 16,
          fontFamily: fontFamily,
          color: AppColors.textPrimary,
          letterSpacing: 0.1,
        ),
        bodyMedium: const TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 14,
            fontFamily: fontFamily,
            color: AppColors.textPrimary,
            letterSpacing: 0.1),
        bodySmall: const TextStyle(
          fontWeight: FontWeight.w400,
          fontSize: 12,
          fontFamily: fontFamily,
          color: AppColors.textSecondary,
          letterSpacing: 0.1,
        ),
        displayLarge: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w800,
          fontFamily: fontFamily,
          color: AppColors.textPrimary,
          letterSpacing: 0.5,
        ),
        displayMedium: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          fontFamily: fontFamily,
          color: AppColors.textPrimary,
          letterSpacing: 0.3,
        ),
        displaySmall: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          fontFamily: fontFamily,
          color: AppColors.textPrimary,
          letterSpacing: 0.2,
        ),
        headlineLarge: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: 14,
          fontFamily: fontFamily,
          color: AppColors.textPrimary,
          letterSpacing: 0.1,
        ),
        headlineMedium: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: 12,
          fontFamily: fontFamily,
          color: AppColors.textPrimary,
          letterSpacing: 0.1,
        ),
        headlineSmall: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: 26,
          fontFamily: '$fontFamily-Bold',
          color: AppColors.textPrimary,
          letterSpacing: 0.5,
        ),
        labelLarge: const TextStyle(
          fontWeight: FontWeight.w400,
          fontSize: 14,
          fontFamily: fontFamily,
          color: AppColors.textPrimary,
          letterSpacing: 0.1,
        ),
        labelMedium: const TextStyle(
          fontWeight: FontWeight.w400,
          fontSize: 12,
          fontFamily: fontFamily,
          color: AppColors.textSecondary,
          letterSpacing: 0.1,
        ),
        labelSmall: const TextStyle(
          fontWeight: FontWeight.w400,
          fontSize: 10,
          fontFamily: fontFamily,
          color: AppColors.textMuted,
          letterSpacing: 0.1,
        ),
      )),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide:
              const BorderSide(color: AppColors.borderColor, width: 1.5),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide:
              const BorderSide(color: AppColors.borderColor, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.error, width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.error, width: 2),
        ),
        filled: true,
        fillColor: AppColors.backgroundCard,
        hintStyle: const TextStyle(
          color: AppColors.textMuted,
          fontSize: 14,
          fontWeight: FontWeight.w400,
        ),
        labelStyle: const TextStyle(
          color: AppColors.textSecondary,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.backgroundSecondary,
        selectedItemColor: AppColors.primary,
        elevation: 8,
        type: BottomNavigationBarType.shifting,
        selectedLabelStyle: TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 12,
          fontFamily: fontFamily,
          letterSpacing: 0.1,
        ),
        unselectedLabelStyle: TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 12,
          letterSpacing: 0.1,
        ),
        unselectedItemColor: AppColors.textMuted,
        showUnselectedLabels: true,
      ),
      cardTheme: const CardThemeData(
        color: AppColors.backgroundCard,
        elevation: 4,
        shadowColor: AppColors.shadowColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
        margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.buttonColor,
          foregroundColor: AppColors.buttonTextColor,
          elevation: 4,
          shadowColor: AppColors.shadowColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.2,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          side: const BorderSide(color: AppColors.primary, width: 1.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.2,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primary,
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.2,
          ),
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
        elevation: 6,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
      ),
      chipTheme: const ChipThemeData(
        backgroundColor: AppColors.backgroundCard,
        selectedColor: AppColors.primary,
        disabledColor: AppColors.greyDark,
        labelStyle: TextStyle(color: AppColors.textPrimary),
        secondaryLabelStyle: TextStyle(color: AppColors.white),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
        ),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppColors.primary;
          }
          return AppColors.grey;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppColors.primary.withAlpha((0.5 * 255).toInt());
          }
          return AppColors.greyDark;
        }),
      ),
      sliderTheme: const SliderThemeData(
        activeTrackColor: AppColors.primary,
        inactiveTrackColor: AppColors.greyDark,
        thumbColor: AppColors.primary,
        overlayColor: AppColors.glowSubtle,
      ),
    );
  }

  // DARK THEME - Enhanced for UGO2 branding (similar to light theme for consistency)
  static ThemeData darkTheme(BuildContext context) {
    ThemeData originalTheme = ThemeData.dark();
    const String fontFamily = 'NotoSans';
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      primaryColor: AppColors.primary,
      primaryColorLight: AppColors.primaryLight,
      primaryColorDark: AppColors.primaryDark,
      scaffoldBackgroundColor: AppColors.backgroundPrimary,
      disabledColor: AppColors.greyHintColor,
      fontFamily: GoogleFonts.notoSans().fontFamily,
      shadowColor: AppColors.shadowColor,
      hintColor: AppColors.textMuted,
      dividerColor: AppColors.dividerColor,
      splashColor: AppColors.primary.withAlpha((0.3 * 255).toInt()),
      textSelectionTheme: TextSelectionThemeData(
        selectionColor: AppColors.textSelectionColor,
        selectionHandleColor: AppColors.primary,
      ),
      unselectedWidgetColor: AppColors.textSecondary,
      appBarTheme: const AppBarTheme(
        color: AppColors.backgroundSecondary,
        surfaceTintColor: AppColors.primary,
        elevation: 0,
        shadowColor: AppColors.shadowColor,
        titleTextStyle: TextStyle(
          color: AppColors.textPrimary,
          fontSize: 24,
          fontFamily: fontFamily,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
        iconTheme: IconThemeData(color: AppColors.primary, size: 24),
        actionsIconTheme: IconThemeData(color: AppColors.primary, size: 24),
      ),
      dialogTheme: const DialogThemeData(
        backgroundColor: AppColors.backgroundSecondary,
        elevation: 8,
        shadowColor: AppColors.shadowColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
        titleTextStyle: TextStyle(
          color: AppColors.textPrimary,
          fontSize: 18,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.3,
        ),
      ),
      buttonTheme: originalTheme.buttonTheme.copyWith(
        buttonColor: AppColors.buttonColor,
        textTheme: ButtonTextTheme.accent,
        minWidth: 30,
        splashColor: AppColors.primaryLight,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      snackBarTheme: const SnackBarThemeData(
        backgroundColor: AppColors.backgroundSecondary,
        actionTextColor: AppColors.primary,
        contentTextStyle: TextStyle(color: AppColors.textPrimary),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
        ),
      ),
      textTheme: GoogleFonts.notoSansTextTheme(originalTheme.textTheme.copyWith(
        titleLarge: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: 16,
          fontFamily: fontFamily,
          color: AppColors.textPrimary,
          letterSpacing: 0.2,
        ),
        titleMedium: const TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 16,
          fontFamily: fontFamily,
          color: AppColors.textPrimary,
          letterSpacing: 0.1,
        ),
        titleSmall: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w300,
          fontFamily: fontFamily,
          color: AppColors.textSecondary,
          letterSpacing: 0.1,
        ),
        bodyLarge: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 16,
          fontFamily: fontFamily,
          color: AppColors.textPrimary,
          letterSpacing: 0.1,
        ),
        bodyMedium: const TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 14,
          fontFamily: fontFamily,
          color: AppColors.textPrimary,
          letterSpacing: 0.1,
        ),
        bodySmall: const TextStyle(
          fontWeight: FontWeight.w400,
          fontSize: 12,
          fontFamily: fontFamily,
          color: AppColors.textSecondary,
          letterSpacing: 0.1,
        ),
        displayLarge: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w800,
          fontFamily: fontFamily,
          color: AppColors.textPrimary,
          letterSpacing: 0.5,
        ),
        displayMedium: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          fontFamily: fontFamily,
          color: AppColors.textPrimary,
          letterSpacing: 0.3,
        ),
        displaySmall: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          fontFamily: fontFamily,
          color: AppColors.textPrimary,
          letterSpacing: 0.2,
        ),
        headlineLarge: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: 14,
          fontFamily: fontFamily,
          color: AppColors.textPrimary,
          letterSpacing: 0.1,
        ),
        headlineMedium: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: 12,
          fontFamily: fontFamily,
          color: AppColors.textPrimary,
          letterSpacing: 0.1,
        ),
        headlineSmall: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: 26,
          fontFamily: '$fontFamily-Bold',
          color: AppColors.textPrimary,
          letterSpacing: 0.5,
        ),
        labelLarge: const TextStyle(
          fontWeight: FontWeight.w400,
          fontSize: 14,
          fontFamily: fontFamily,
          color: AppColors.textPrimary,
          letterSpacing: 0.1,
        ),
        labelMedium: const TextStyle(
          fontWeight: FontWeight.w400,
          fontSize: 12,
          fontFamily: fontFamily,
          color: AppColors.textSecondary,
          letterSpacing: 0.1,
        ),
        labelSmall: const TextStyle(
          fontWeight: FontWeight.w400,
          fontSize: 10,
          fontFamily: fontFamily,
          color: AppColors.textMuted,
          letterSpacing: 0.1,
        ),
      )),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide:
              const BorderSide(color: AppColors.borderColor, width: 1.5),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide:
              const BorderSide(color: AppColors.borderColor, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.error, width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.error, width: 2),
        ),
        filled: true,
        fillColor: AppColors.backgroundCard,
        hintStyle: const TextStyle(
          color: AppColors.textMuted,
          fontSize: 14,
          fontWeight: FontWeight.w400,
        ),
        labelStyle: const TextStyle(
          color: AppColors.textSecondary,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.backgroundSecondary,
        selectedItemColor: AppColors.primary,
        elevation: 8,
        type: BottomNavigationBarType.shifting,
        selectedLabelStyle: TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 12,
          fontFamily: fontFamily,
          letterSpacing: 0.1,
        ),
        unselectedLabelStyle: TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 12,
          letterSpacing: 0.1,
        ),
        unselectedItemColor: AppColors.textMuted,
        showUnselectedLabels: true,
      ),
      cardTheme: const CardThemeData(
        color: AppColors.backgroundCard,
        elevation: 4,
        shadowColor: AppColors.shadowColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
        margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.buttonColor,
          foregroundColor: AppColors.buttonTextColor,
          elevation: 4,
          shadowColor: AppColors.shadowColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.2,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          side: const BorderSide(color: AppColors.primary, width: 1.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.2,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primary,
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.2,
          ),
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
        elevation: 6,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
      ),
      chipTheme: const ChipThemeData(
        backgroundColor: AppColors.backgroundCard,
        selectedColor: AppColors.primary,
        disabledColor: AppColors.greyDark,
        labelStyle: TextStyle(color: AppColors.textPrimary),
        secondaryLabelStyle: TextStyle(color: AppColors.white),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
        ),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppColors.primary;
          }
          return AppColors.grey;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppColors.primary.withAlpha((0.5 * 255).toInt());
          }
          return AppColors.greyDark;
        }),
      ),
      sliderTheme: const SliderThemeData(
        activeTrackColor: AppColors.primary,
        inactiveTrackColor: AppColors.greyDark,
        thumbColor: AppColors.primary,
        overlayColor: AppColors.glowSubtle,
      ),
    );
  }
}
