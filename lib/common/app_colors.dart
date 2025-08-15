import 'package:flutter/material.dart';

class AppColors {
  // UGO2 Theme Colors - Enhanced for visual appeal based on color theory
  // Primary brand colors with gradient variations
  static const Color primary = Color(0xFFFFBA26); // Orange - main brand color
  static const Color primaryLight =
      Color(0xFFFFC85C); // Lighter orange for glow
  static const Color primaryLighter =
      Color(0xFFFFD580); // Very light orange for highlights
  static const Color primaryDark = Color(0xFFE6A722); // Darker orange
  static const Color primaryDarker =
      Color(0xFFCC941E); // Deep orange for shadows

  // Secondary colors with sophisticated variations
  static const Color secondary = Color(0xFFF8F9FA); // Light gray background
  static const Color secondaryLight = Color(0xFFFFFFFF); // Pure white
  static const Color secondaryDark = Color(0xFFE9ECEF); // Slightly darker gray
  static const Color secondaryDarker = Color(0xFFDEE2E6); // Medium gray

  // Accent colors for enhanced visual appeal
  static const Color accent =
      Color(0xFFFFD54F); // Golden yellow accent for highlights
  static const Color accentLight =
      Color(0xFFFFE082); // Light golden yellow for subtle highlights
  static const Color accentLighter =
      Color(0xFFFFECB3); // Very light golden yellow for glows
  static const Color accentDark =
      Color(0xFFFFB300); // Darker golden yellow for depth

  // Surface colors with depth and sophistication
  static const Color surface = Color(0xFFFFFFFF); // Main surface color (white)
  static const Color surfaceLight = Color(0xFFF8F9FA); // Very light gray
  static const Color surfaceDark = Color(0xFFE9ECEF); // Light gray
  static const Color surfaceVariant = Color(0xFFF1F3F4); // Variant surface

  // Common colors
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color grey = Color(0xFF6C757D); // Updated to medium grey
  static const Color greyLight =
      Color(0xFFADB5BD); // Light grey for secondary text
  static const Color greyLighter = Color(0xFFDEE2E6); // Very light grey
  static const Color greyDark = Color(0xFF495057); // Dark grey for backgrounds
  static const Color greyDarker = Color(0xFF343A40); // Very dark grey
  static const Color transparent = Colors.transparent;

  // Status colors with enhanced visual appeal
  static const Color success = Color(0xFF00D4AA); // Teal green for success
  static const Color successLight = Color(0xFF66E6C7); // Light teal
  static const Color successDark = Color(0xFF00A888); // Dark teal
  static const Color warning = Color(0xFFFFB74D); // Orange for warnings
  static const Color warningLight = Color(0xFFFFCC80); // Light orange
  static const Color warningDark = Color(0xFFFF9800); // Dark orange
  static const Color error = Color(0xFFFF5252); // Red for errors
  static const Color errorLight = Color(0xFFFF8A80); // Light red
  static const Color errorDark = Color(0xFFD32F2F); // Dark red
  static const Color info =
      Color(0xFFFFBA26); // Orange for info (matches primary)
  static const Color infoLight = Color(0xFFFFC85C); // Light orange
  static const Color infoDark = Color(0xFFE6A722); // Dark orange

  // Legacy colors for backward compatibility
  static const Color red = Color(0xFFFF5252); // Same as error
  static const Color green = Color(0xFF00D4AA); // Same as success

  // Material colors
  static const MaterialColor darkGrey = Colors.grey;
  static const MaterialColor blue = Colors.blue;
  static const MaterialColor orange = Colors.orange;

  // UI specific colors with enhanced sophistication
  static const Color greyHintColor = Color(0xFF6C757D);
  static const Color greyHeader = Color(0xFF99AABE);
  static Color textSelectionColor = primary.withAlpha((0.3 * 255).toInt());
  static const Color goldenColor = Color(0xFFFFD700);

  // Button colors with enhanced visual appeal
  static const Color buttonColor = Color(0xFFFFBA26); // Orange
  static const Color buttonColorLight =
      Color(0xFFFFC85C); // Light orange button
  static const Color buttonColorDark = Color(0xFFE6A722); // Dark orange button
  static const Color buttonTextColor = Color(0xFFFFFFFF); // White text
  static const Color buttonSecondaryColor = Color(0xFFF8F9FA); // Light button
  static const Color buttonSecondaryColorLight =
      Color(0xFFFFFFFF); // White button
  static const Color buttonSecondaryTextColor =
      Color(0xFFFFBA26); // Orange text on light

  // Background colors with depth and sophistication
  static const Color backgroundPrimary = Color(0xFFFFFFFF); // White background
  static const Color backgroundSecondary =
      Color(0xFFF8F9FA); // Light grey background
  static const Color backgroundTertiary =
      Color(0xFFE9ECEF); // Slightly darker grey
  static const Color backgroundCard = Color(0xFFFFFFFF); // White for cards
  static const Color backgroundCardLight =
      Color(0xFFF8F9FA); // Very light grey cards
  static const Color backgroundOverlay =
      Color(0x80000000); // Semi-transparent overlay

  // Text colors with enhanced hierarchy
  static const Color textPrimary = Color(0xFF212529); // Dark text
  static const Color textSecondary = Color(0xFF495057); // Medium grey text
  static const Color textTertiary = Color(0xFF6C757D); // Light grey text
  static const Color textMuted = Color(0xFFADB5BD); // Muted text
  static const Color textAccent = Color(0xFFFFBA26); // Orange accent text
  static const Color textAccentLight =
      Color(0xFFFFC85C); // Light orange accent text
  static const Color textSuccess = Color(0xFF00D4AA); // Success text
  static const Color textWarning = Color(0xFFFFB74D); // Warning text
  static const Color textError = Color(0xFFFF5252); // Error text

  // Border and divider colors with enhanced sophistication
  static const Color borderColor = Color(0xFFDEE2E6); // Light grey borders
  static const Color borderColorLight = Color(0xFFE9ECEF); // Lighter borders
  static const Color borderColorLighter =
      Color(0xFFF1F3F4); // Very light borders
  static const Color borderColorAccent =
      Color(0xFFFFBA26); // Orange accent borders
  static const Color dividerColor = Color(0xFFE9ECEF); // Light grey dividers
  static const Color dividerColorLight =
      Color(0xFFF1F3F4); // Very light dividers

  // Shadow and overlay colors with enhanced depth
  static const Color shadowColor = Color(0x1A000000); // Very light shadow
  static const Color shadowColorLight = Color(0x0D000000); // Extra light shadow
  static const Color overlayColor =
      Color(0x80000000); // Semi-transparent overlay
  static const Color overlayColorLight = Color(0x40000000); // Light overlay

  // Gradient colors for enhanced visual appeal
  static const Color gradientStart = Color(0xFFFFBA26); // Orange start
  static const Color gradientEnd = Color(0xFFE6A722); // Darker orange end
  static const Color gradientAccentStart =
      Color(0xFFFFD54F); // Golden yellow start
  static const Color gradientAccentEnd =
      Color(0xFFFFB300); // Darker golden yellow end

  // Glow and highlight colors (mimicking the logo's glowing effect)
  static const Color glowPrimary = Color(0xFFFFD580); // Primary glow
  static const Color glowAccent = Color(0xFFFFECB3); // Accent glow
  static const Color glowSubtle = Color(0x1AFFBA26); // Subtle glow overlay
}
