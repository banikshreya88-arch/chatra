import 'package:flutter/material.dart';

class ChatraColors {
  ChatraColors._();

  static const Color neonPurple = Color(0xFF8B5CF6);
  static const Color electricBlue = Color(0xFF2563EB);
  static const Color cyanGlow = Color(0xFF06B6D4);
  static const Color royalGold = Color(0xFFF59E0B);
  static const Color unreadEmerald = Color(0xFF10B981);
  static const Color dangerRed = Color(0xFFEF4444);

  // Dark Mode
  static const Color darkCanvas = Color(0xFF0B0D14);
  static const Color darkSurface = Color(0xFF141824);
  static const Color darkSurfaceElevated = Color(0xFF1C2233);
  static const Color darkDivider = Color(0xFF232A3E);
  static const Color darkTextPrimary = Color(0xFFF8FAFC);
  static const Color darkTextSecondary = Color(0xFF94A3B8);

  // Light Mode
  static const Color lightCanvas = Color(0xFFF8FAFC);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceElevated = Color(0xFFF1F5F9);
  static const Color lightDivider = Color(0xFFE2E8F0);
  static const Color lightTextPrimary = Color(0xFF0F172A);
  static const Color lightTextSecondary = Color(0xFF475569);

  static const LinearGradient brandGradient = LinearGradient(
    colors: [neonPurple, electricBlue, cyanGlow],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
