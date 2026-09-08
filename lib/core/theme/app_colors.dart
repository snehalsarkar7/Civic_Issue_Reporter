import 'package:flutter/material.dart';

/// Centralized color palette for the Civic Issue Reporter application.
/// Follows modern civic-tech design principles with rich, accessible contrasts.
class AppColors {
  AppColors._();

  // Primary Palette (Deep Indigo & Civic Blue)
  static const Color primary = Color(0xFF1E3A8A); // Deep Indigo
  static const Color primaryLight = Color(0xFF3B82F6); // Vibrant Blue
  static const Color primaryDark = Color(0xFF172554); // Midnight Blue
  static const Color primaryContainer = Color(0xFFEFF6FF); // Soft Ice Blue
  static const Color onPrimaryContainer = Color(0xFF1E40AF);

  // Secondary Palette (Modern Civic Teal)
  static const Color secondary = Color(0xFF0D9488); // Teal
  static const Color secondaryLight = Color(0xFF14B8A6);
  static const Color secondaryDark = Color(0xFF115E59);
  static const Color secondaryContainer = Color(0xFFF0FDFA);
  static const Color onSecondaryContainer = Color(0xFF0F766E);

  // Accent & Action Palette (Warm Amber / Energy Orange)
  static const Color accent = Color(0xFFF59E0B); // Amber
  static const Color accentDark = Color(0xFFD97706);
  static const Color accentContainer = Color(0xFFFFFBEB);
  static const Color orange = Color(0xFFEA580C);

  // Semantic Status Colors
  static const Color success = Color(0xFF10B981); // Emerald Green
  static const Color successContainer = Color(0xFFECFDF5);
  static const Color onSuccessContainer = Color(0xFF065F46);

  static const Color warning = Color(0xFFF59E0B); // Amber
  static const Color warningContainer = Color(0xFFFFFBEB);
  static const Color onWarningContainer = Color(0xFF92400E);

  static const Color error = Color(0xFFEF4444); // Crimson Red
  static const Color errorContainer = Color(0xFFFEF2F2);
  static const Color onErrorContainer = Color(0xFF991B1B);

  static const Color info = Color(0xFF3B82F6); // Blue
  static const Color infoContainer = Color(0xFFEFF6FF);
  static const Color onInfoContainer = Color(0xFF1D4ED8);

  static const Color pending = Color(0xFFF97316); // Bright Orange
  static const Color pendingContainer = Color(0xFFFFF7ED);
  static const Color onPendingContainer = Color(0xFF9A3412);

  static const Color underReview = Color(0xFF8B5CF6); // Purple
  static const Color underReviewContainer = Color(0xFFF5F3FF);
  static const Color onUnderReviewContainer = Color(0xFF5B21B6);

  // Neutral Light Theme Tones
  static const Color lightBackground = Color(0xFFF8FAFC); // Slate 50
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceVariant = Color(0xFFF1F5F9); // Slate 100
  static const Color lightCardBorder = Color(0xFFE2E8F0); // Slate 200
  static const Color lightTextPrimary = Color(0xFF0F172A); // Slate 900
  static const Color lightTextSecondary = Color(0xFF475569); // Slate 600
  static const Color lightTextMuted = Color(0xFF94A3B8); // Slate 400

  // Neutral Dark Theme Tones
  static const Color darkBackground = Color(0xFF0B0F17); // Deep Navy Black
  static const Color darkSurface = Color(0xFF131B2E); // Deep Slate Navy
  static const Color darkSurfaceVariant = Color(0xFF1E293B); // Slate 800
  static const Color darkCardBorder = Color(0xFF334155); // Slate 700
  static const Color darkTextPrimary = Color(0xFFF8FAFC); // Slate 50
  static const Color darkTextSecondary = Color(0xFFCBD5E1); // Slate 300
  static const Color darkTextMuted = Color(0xFF64748B); // Slate 500

  // Category Accent Colors
  static const Color catPothole = Color(0xFFDC2626); // Red
  static const Color catStreetlight = Color(0xFFD97706); // Amber
  static const Color catGarbage = Color(0xFFEA580C); // Orange
  static const Color catWater = Color(0xFF0284C7); // Sky Blue
  static const Color catRoad = Color(0xFF7C3AED); // Violet
  static const Color catDrainage = Color(0xFF0D9488); // Teal
  static const Color catTraffic = Color(0xFFE11D48); // Rose
  static const Color catProperty = Color(0xFF4F46E5); // Indigo
  static const Color catDumping = Color(0xFFB45309); // Brown
  static const Color catOther = Color(0xFF64748B); // Slate
}
