import 'package:flutter/material.dart';

class AppSpacing {
  // Base spacing unit (8px)
  static const double _baseUnit = 8.0;

  // Spacing tokens
  static const double spacingXSmall = _baseUnit * 0.5; // 4px
  static const double spacingSmall = _baseUnit * 1.0; // 8px
  static const double spacingMedium = _baseUnit * 1.5; // 12px
  static const double spacingLarge = _baseUnit * 2.0; // 16px
  static const double spacingXLarge = _baseUnit * 3.0; // 24px
  static const double spacingXXLarge = _baseUnit * 4.0; // 32px
  static const double spacingXXXLarge = _baseUnit * 6.0; // 48px

  // Border radius tokens
  static const double radiusXSmall = 4.0;
  static const double radiusSmall = 8.0;
  static const double radiusMedium = 12.0;
  static const double radiusLarge = 16.0;
  static const double radiusXLarge = 24.0;
  static const double radiusXXLarge = 32.0;

  // Icon sizes
  static const double iconXSmall = 16.0;
  static const double iconSmall = 20.0;
  static const double iconMedium = 24.0;
  static const double iconLarge = 32.0;
  static const double iconXLarge = 40.0;
  static const double iconXXLarge = 48.0;

  // Component heights
  static const double buttonHeight = 48.0;
  static const double buttonHeightSmall = 36.0;
  static const double buttonHeightLarge = 56.0;
  static const double inputHeight = 48.0;
  static const double appBarHeight = 56.0;
  static const double bottomNavHeight = 80.0;
  static const double tabBarHeight = 48.0;

  // Component widths
  static const double buttonMinWidth = 88.0;
  static const double cardMinWidth = 280.0;
  static const double dialogMaxWidth = 400.0;
  static const double sheetMaxWidth = 600.0;

  // Layout constraints
  static const double maxContentWidth = 1200.0;
  static const double mobileBreakpoint = 600.0;
  static const double tabletBreakpoint = 900.0;
  static const double desktopBreakpoint = 1200.0;

  // Animation durations
  static const Duration animationFast = Duration(milliseconds: 150);
  static const Duration animationMedium = Duration(milliseconds: 300);
  static const Duration animationSlow = Duration(milliseconds: 500);

  // Animation curves
  static const Curve animationCurve = Curves.easeInOut;
  static const Curve animationCurveFast = Curves.easeOut;
  static const Curve animationCurveSlow = Curves.easeIn;

  // Spacing extension for easy access
  static const SpacingExtension spacing = SpacingExtension();
}

class SpacingExtension extends ThemeExtension<SpacingExtension> {
  const SpacingExtension();

  // Spacing getters
  double get xSmall => AppSpacing.spacingXSmall;
  double get small => AppSpacing.spacingSmall;
  double get medium => AppSpacing.spacingMedium;
  double get large => AppSpacing.spacingLarge;
  double get xLarge => AppSpacing.spacingXLarge;
  double get xxLarge => AppSpacing.spacingXXLarge;
  double get xxxLarge => AppSpacing.spacingXXXLarge;

  // Radius getters
  double get radiusXSmall => AppSpacing.radiusXSmall;
  double get radiusSmall => AppSpacing.radiusSmall;
  double get radiusMedium => AppSpacing.radiusMedium;
  double get radiusLarge => AppSpacing.radiusLarge;
  double get radiusXLarge => AppSpacing.radiusXLarge;
  double get radiusXXLarge => AppSpacing.radiusXXLarge;

  // Icon size getters
  double get iconXSmall => AppSpacing.iconXSmall;
  double get iconSmall => AppSpacing.iconSmall;
  double get iconMedium => AppSpacing.iconMedium;
  double get iconLarge => AppSpacing.iconLarge;
  double get iconXLarge => AppSpacing.iconXLarge;
  double get iconXXLarge => AppSpacing.iconXXLarge;

  @override
  SpacingExtension copyWith() {
    return const SpacingExtension();
  }

  @override
  SpacingExtension lerp(ThemeExtension<SpacingExtension>? other, double t) {
    return const SpacingExtension();
  }
}

// Helper class for consistent spacing
class Spacing {
  static const EdgeInsets allXSmall = EdgeInsets.all(AppSpacing.spacingXSmall);
  static const EdgeInsets allSmall = EdgeInsets.all(AppSpacing.spacingSmall);
  static const EdgeInsets allMedium = EdgeInsets.all(AppSpacing.spacingMedium);
  static const EdgeInsets allLarge = EdgeInsets.all(AppSpacing.spacingLarge);
  static const EdgeInsets allXLarge = EdgeInsets.all(AppSpacing.spacingXLarge);
  static const EdgeInsets allXXLarge = EdgeInsets.all(AppSpacing.spacingXXLarge);

  static const EdgeInsets horizontalXSmall = EdgeInsets.symmetric(horizontal: AppSpacing.spacingXSmall);
  static const EdgeInsets horizontalSmall = EdgeInsets.symmetric(horizontal: AppSpacing.spacingSmall);
  static const EdgeInsets horizontalMedium = EdgeInsets.symmetric(horizontal: AppSpacing.spacingMedium);
  static const EdgeInsets horizontalLarge = EdgeInsets.symmetric(horizontal: AppSpacing.spacingLarge);
  static const EdgeInsets horizontalXLarge = EdgeInsets.symmetric(horizontal: AppSpacing.spacingXLarge);

  static const EdgeInsets verticalXSmall = EdgeInsets.symmetric(vertical: AppSpacing.spacingXSmall);
  static const EdgeInsets verticalSmall = EdgeInsets.symmetric(vertical: AppSpacing.spacingSmall);
  static const EdgeInsets verticalMedium = EdgeInsets.symmetric(vertical: AppSpacing.spacingMedium);
  static const EdgeInsets verticalLarge = EdgeInsets.symmetric(vertical: AppSpacing.spacingLarge);
  static const EdgeInsets verticalXLarge = EdgeInsets.symmetric(vertical: AppSpacing.spacingXLarge);

  static const EdgeInsets topXSmall = EdgeInsets.only(top: AppSpacing.spacingXSmall);
  static const EdgeInsets topSmall = EdgeInsets.only(top: AppSpacing.spacingSmall);
  static const EdgeInsets topMedium = EdgeInsets.only(top: AppSpacing.spacingMedium);
  static const EdgeInsets topLarge = EdgeInsets.only(top: AppSpacing.spacingLarge);

  static const EdgeInsets bottomXSmall = EdgeInsets.only(bottom: AppSpacing.spacingXSmall);
  static const EdgeInsets bottomSmall = EdgeInsets.only(bottom: AppSpacing.spacingSmall);
  static const EdgeInsets bottomMedium = EdgeInsets.only(bottom: AppSpacing.spacingMedium);
  static const EdgeInsets bottomLarge = EdgeInsets.only(bottom: AppSpacing.spacingLarge);

  static const EdgeInsets leftXSmall = EdgeInsets.only(left: AppSpacing.spacingXSmall);
  static const EdgeInsets leftSmall = EdgeInsets.only(left: AppSpacing.spacingSmall);
  static const EdgeInsets leftMedium = EdgeInsets.only(left: AppSpacing.spacingMedium);
  static const EdgeInsets leftLarge = EdgeInsets.only(left: AppSpacing.spacingLarge);

  static const EdgeInsets rightXSmall = EdgeInsets.only(right: AppSpacing.spacingXSmall);
  static const EdgeInsets rightSmall = EdgeInsets.only(right: AppSpacing.spacingSmall);
  static const EdgeInsets rightMedium = EdgeInsets.only(right: AppSpacing.spacingMedium);
  static const EdgeInsets rightLarge = EdgeInsets.only(right: AppSpacing.spacingLarge);
}

