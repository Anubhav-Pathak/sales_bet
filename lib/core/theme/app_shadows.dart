import 'package:flutter/material.dart';

class AppShadows {
  // Shadow tokens
  static const List<BoxShadow> shadowXSmall = [
    BoxShadow(
      color: Color(0x0A000000),
      offset: Offset(0, 1),
      blurRadius: 2,
      spreadRadius: 0,
    ),
  ];

  static const List<BoxShadow> shadowSmall = [
    BoxShadow(
      color: Color(0x14000000),
      offset: Offset(0, 1),
      blurRadius: 3,
      spreadRadius: 0,
    ),
    BoxShadow(
      color: Color(0x0A000000),
      offset: Offset(0, 1),
      blurRadius: 2,
      spreadRadius: -1,
    ),
  ];

  static const List<BoxShadow> shadowMedium = [
    BoxShadow(
      color: Color(0x1A000000),
      offset: Offset(0, 4),
      blurRadius: 6,
      spreadRadius: -1,
    ),
    BoxShadow(
      color: Color(0x0A000000),
      offset: Offset(0, 2),
      blurRadius: 4,
      spreadRadius: -2,
    ),
  ];

  static const List<BoxShadow> shadowLarge = [
    BoxShadow(
      color: Color(0x25000000),
      offset: Offset(0, 10),
      blurRadius: 15,
      spreadRadius: -3,
    ),
    BoxShadow(
      color: Color(0x0A000000),
      offset: Offset(0, 4),
      blurRadius: 6,
      spreadRadius: -2,
    ),
  ];

  static const List<BoxShadow> shadowXLarge = [
    BoxShadow(
      color: Color(0x25000000),
      offset: Offset(0, 20),
      blurRadius: 25,
      spreadRadius: -5,
    ),
    BoxShadow(
      color: Color(0x0A000000),
      offset: Offset(0, 10),
      blurRadius: 10,
      spreadRadius: -5,
    ),
  ];

  static const List<BoxShadow> shadowXXLarge = [
    BoxShadow(
      color: Color(0x40000000),
      offset: Offset(0, 25),
      blurRadius: 50,
      spreadRadius: -12,
    ),
  ];

  // Colored shadows
  static List<BoxShadow> primaryShadow = [
    const BoxShadow(
      color: Color(0x1A6750A4),
      offset: Offset(0, 4),
      blurRadius: 6,
      spreadRadius: -1,
    ),
    const BoxShadow(
      color: Color(0x0A6750A4),
      offset: Offset(0, 2),
      blurRadius: 4,
      spreadRadius: -2,
    ),
  ];

  static List<BoxShadow> successShadow = [
    const BoxShadow(
      color: Color(0x1A4CAF50),
      offset: Offset(0, 4),
      blurRadius: 6,
      spreadRadius: -1,
    ),
    const BoxShadow(
      color: Color(0x0A4CAF50),
      offset: Offset(0, 2),
      blurRadius: 4,
      spreadRadius: -2,
    ),
  ];

  static List<BoxShadow> errorShadow = [
    const BoxShadow(
      color: Color(0x1ABA1A1A),
      offset: Offset(0, 4),
      blurRadius: 6,
      spreadRadius: -1,
    ),
    const BoxShadow(
      color: Color(0x0ABA1A1A),
      offset: Offset(0, 2),
      blurRadius: 4,
      spreadRadius: -2,
    ),
  ];

  static List<BoxShadow> warningShadow = [
    const BoxShadow(
      color: Color(0x1AFF9800),
      offset: Offset(0, 4),
      blurRadius: 6,
      spreadRadius: -1,
    ),
    const BoxShadow(
      color: Color(0x0AFF9800),
      offset: Offset(0, 2),
      blurRadius: 4,
      spreadRadius: -2,
    ),
  ];

  // Inner shadows
  static const List<BoxShadow> innerShadow = [
    BoxShadow(
      color: Color(0x14000000),
      offset: Offset(0, 2),
      blurRadius: 4,
      spreadRadius: 0,
    ),
  ];

  // Glow effects
  static List<BoxShadow> glowPrimary = [
    const BoxShadow(
      color: Color(0x336750A4),
      offset: Offset(0, 0),
      blurRadius: 20,
      spreadRadius: 0,
    ),
  ];

  static List<BoxShadow> glowSuccess = [
    const BoxShadow(
      color: Color(0x334CAF50),
      offset: Offset(0, 0),
      blurRadius: 20,
      spreadRadius: 0,
    ),
  ];

  static List<BoxShadow> glowError = [
    const BoxShadow(
      color: Color(0x33BA1A1A),
      offset: Offset(0, 0),
      blurRadius: 20,
      spreadRadius: 0,
    ),
  ];

  // Shadows extension for easy access
  static const ShadowsExtension shadows = ShadowsExtension();
}

class ShadowsExtension extends ThemeExtension<ShadowsExtension> {
  const ShadowsExtension();

  // Shadow getters
  List<BoxShadow> get xSmall => AppShadows.shadowXSmall;
  List<BoxShadow> get small => AppShadows.shadowSmall;
  List<BoxShadow> get medium => AppShadows.shadowMedium;
  List<BoxShadow> get large => AppShadows.shadowLarge;
  List<BoxShadow> get xLarge => AppShadows.shadowXLarge;
  List<BoxShadow> get xxLarge => AppShadows.shadowXXLarge;

  // Colored shadow getters
  List<BoxShadow> get primary => AppShadows.primaryShadow;
  List<BoxShadow> get success => AppShadows.successShadow;
  List<BoxShadow> get error => AppShadows.errorShadow;
  List<BoxShadow> get warning => AppShadows.warningShadow;

  // Special effect getters
  List<BoxShadow> get inner => AppShadows.innerShadow;
  List<BoxShadow> get glowPrimary => AppShadows.glowPrimary;
  List<BoxShadow> get glowSuccess => AppShadows.glowSuccess;
  List<BoxShadow> get glowError => AppShadows.glowError;

  @override
  ShadowsExtension copyWith() {
    return const ShadowsExtension();
  }

  @override
  ShadowsExtension lerp(ThemeExtension<ShadowsExtension>? other, double t) {
    return const ShadowsExtension();
  }
}

// Helper class for shadow utilities
class ShadowUtils {
  static List<BoxShadow> withColor(List<BoxShadow> shadows, Color color) {
    return shadows.map((shadow) => BoxShadow(
      color: color.withOpacity(shadow.color.opacity),
      offset: shadow.offset,
      blurRadius: shadow.blurRadius,
      spreadRadius: shadow.spreadRadius,
    )).toList();
  }

  static List<BoxShadow> withOpacity(List<BoxShadow> shadows, double opacity) {
    return shadows.map((shadow) => BoxShadow(
      color: shadow.color.withOpacity(opacity),
      offset: shadow.offset,
      blurRadius: shadow.blurRadius,
      spreadRadius: shadow.spreadRadius,
    )).toList();
  }

  static List<BoxShadow> withBlur(List<BoxShadow> shadows, double blurRadius) {
    return shadows.map((shadow) => BoxShadow(
      color: shadow.color,
      offset: shadow.offset,
      blurRadius: blurRadius,
      spreadRadius: shadow.spreadRadius,
    )).toList();
  }

  static List<BoxShadow> withOffset(List<BoxShadow> shadows, Offset offset) {
    return shadows.map((shadow) => BoxShadow(
      color: shadow.color,
      offset: offset,
      blurRadius: shadow.blurRadius,
      spreadRadius: shadow.spreadRadius,
    )).toList();
  }

  static List<BoxShadow> combine(List<BoxShadow> shadows1, List<BoxShadow> shadows2) {
    return [...shadows1, ...shadows2];
  }
}

