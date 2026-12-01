import 'package:flutter/material.dart';
import 'chatra_colors.dart';
import 'chatra_typography.dart';

class ChatraTheme {
  ChatraTheme._();

  static ThemeData get darkTheme => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: ChatraColors.darkCanvas,
        colorScheme: const ColorScheme.dark(
          primary: ChatraColors.neonPurple,
          secondary: ChatraColors.cyanGlow,
          tertiary: ChatraColors.royalGold,
          surface: ChatraColors.darkSurface,
          onPrimary: Colors.white,
          onSurface: ChatraColors.darkTextPrimary,
        ),
        dividerColor: ChatraColors.darkDivider,
        textTheme: ChatraTypography.buildTextTheme(
          ChatraColors.darkTextPrimary,
          ChatraColors.darkTextSecondary,
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: ChatraColors.neonPurple,
          foregroundColor: Colors.white,
        ),
      );

  static ThemeData get lightTheme => ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: ChatraColors.lightCanvas,
        colorScheme: const ColorScheme.light(
          primary: ChatraColors.neonPurple,
          secondary: ChatraColors.electricBlue,
          tertiary: ChatraColors.royalGold,
          surface: ChatraColors.lightSurface,
          onPrimary: Colors.white,
          onSurface: ChatraColors.lightTextPrimary,
        ),
        dividerColor: ChatraColors.lightDivider,
        textTheme: ChatraTypography.buildTextTheme(
          ChatraColors.lightTextPrimary,
          ChatraColors.lightTextSecondary,
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: ChatraColors.neonPurple,
          foregroundColor: Colors.white,
        ),
      );
}
