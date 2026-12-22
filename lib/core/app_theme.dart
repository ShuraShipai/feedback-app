import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

/// Design tokens: the iOS system palette, the HIG type scale, and the
/// measurements that go with them. Every widget reads from here.
class AppTheme {
  AppTheme._();

  // Palette - HIG > Colour, system colours.
  static const tint = Color(0xFF007AFF); // systemBlue: anything tappable
  static const label = Color(0xFF000000); // label
  static const secondaryLabel = Color(0xFF8A8A8E); // secondaryLabel
  static const tertiaryLabel = Color(0xFFC7C7CC); // placeholderText
  static const separator = Color(0xFFC6C6C8); // separator
  static const canvas = Color(0xFFF2F2F7); // systemGroupedBackground
  static const card = Color(0xFFFFFFFF); // secondarySystemGroupedBackground
  static const destructive = Color(0xFFFF3B30); // systemRed
  static const success = Color(0xFF34C759); // systemGreen
  static const brand = Color(0xFF226B55); // the app mark, nothing else

  // Measurements - HIG > Layout.
  static const margin = 16.0;
  static const sectionRadius = 10.0;
  static const rowMinHeight = 44.0;
  static const buttonHeight = 50.0;
  static const buttonRadius = 14.0;
  static const labelColumn = 96.0;

  // Type scale - HIG > Typography, iOS text styles.
  static const largeTitle = TextStyle(
    fontSize: 34,
    height: 41 / 34,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.4,
    color: label,
  );
  static const title2 = TextStyle(
    fontSize: 22,
    height: 28 / 22,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.2,
    color: label,
  );
  static const headline = TextStyle(
    fontSize: 17,
    height: 22 / 17,
    fontWeight: FontWeight.w600,
    color: label,
  );
  static const body = TextStyle(fontSize: 17, height: 22 / 17, color: label);
  static const callout = TextStyle(fontSize: 16, height: 21 / 16, color: label);
  static const subhead = TextStyle(
    fontSize: 15,
    height: 20 / 15,
    color: secondaryLabel,
  );
  static const footnote = TextStyle(
    fontSize: 13,
    height: 18 / 13,
    color: secondaryLabel,
  );
  static const caption = TextStyle(
    fontSize: 12,
    height: 16 / 12,
    color: secondaryLabel,
  );

  static const sectionHeader = TextStyle(
    fontSize: 13,
    height: 18 / 13,
    color: secondaryLabel,
    letterSpacing: 0.4,
  );

  static const CupertinoThemeData cupertino = CupertinoThemeData(
    brightness: Brightness.light,
    primaryColor: tint,
    primaryContrastingColor: CupertinoColors.white,
    scaffoldBackgroundColor: canvas,
    barBackgroundColor: canvas,
    textTheme: CupertinoTextThemeData(primaryColor: tint),
  );

  static ThemeData get light => ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: canvas,
    canvasColor: canvas,
    // iOS has no ripple; rows and buttons animate their own pressed state.
    splashFactory: NoSplash.splashFactory,
    highlightColor: Colors.transparent,
    colorScheme: ColorScheme.fromSeed(
      seedColor: tint,
      brightness: Brightness.light,
      surface: card,
    ),
    textTheme: const TextTheme(
      headlineMedium: largeTitle,
      titleMedium: headline,
      bodyMedium: subhead,
    ),
    inputDecorationTheme: const InputDecorationThemeData(
      isDense: true,
      filled: false,
      border: InputBorder.none,
      enabledBorder: InputBorder.none,
      focusedBorder: InputBorder.none,
      errorBorder: InputBorder.none,
      focusedErrorBorder: InputBorder.none,
      hintStyle: TextStyle(color: tertiaryLabel, fontSize: 17),
      errorStyle: TextStyle(color: destructive, fontSize: 13),
      contentPadding: EdgeInsets.zero,
    ),
  );
}
