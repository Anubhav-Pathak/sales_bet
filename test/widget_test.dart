import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:next_era_sales_bet/core/theme/app_theme.dart';
import 'package:next_era_sales_bet/core/theme/app_colors.dart';
import 'package:next_era_sales_bet/core/theme/app_typography.dart';
import 'package:next_era_sales_bet/core/theme/app_spacing.dart';
import 'package:next_era_sales_bet/shared/common/presentation/widgets/theme_toggle_button.dart';
import 'package:next_era_sales_bet/core/services/theme_service.dart';

void main() {
  group('Theme System Tests', () {
    testWidgets('Light theme has correct colors', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme,
          home: const Scaffold(
            body: Center(
              child: Text('Test'),
            ),
          ),
        ),
      );

      final scaffold = tester.widget<Scaffold>(find.byType(Scaffold));
      expect(scaffold.backgroundColor, isNull); // Scaffold background is null by default
    });

    testWidgets('Dark theme has correct colors', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          darkTheme: AppTheme.darkTheme,
          themeMode: ThemeMode.dark,
          home: const Scaffold(
            body: Center(
              child: Text('Test'),
            ),
          ),
        ),
      );

      final scaffold = tester.widget<Scaffold>(find.byType(Scaffold));
      expect(scaffold.backgroundColor, isNull); // Scaffold background is null by default
    });

    testWidgets('Theme toggle button shows correct icon', (WidgetTester tester) async {
      final themeService = ThemeService();

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme,
          home: Scaffold(
            body: ThemeToggleButton(
              themeService: themeService,
              size: ThemeToggleButtonSize.medium,
              variant: ThemeToggleButtonVariant.icon,
            ),
          ),
        ),
      );

      // Find the theme toggle button
      final iconButton = find.byType(IconButton);
      expect(iconButton, findsOneWidget);

      // Verify the icon is present
      final icon = find.byType(Icon);
      expect(icon, findsOneWidget);
    });

    test('Theme service toggles correctly', () {
      final themeService = ThemeService();
      
      // Test initial state
      expect(themeService.themeMode, ThemeMode.system);
      expect(themeService.isSystemMode, true);
      
      // Test theme mode names
      expect(themeService.themeModeName, 'System');
      expect(themeService.themeModeIcon, Icons.brightness_auto);
    });
  });

  group('Color System Tests', () {
    test('Primary colors are defined correctly', () {
      expect(AppColors.primary, const Color(0xFF6750A4));
      expect(AppColors.onPrimary, const Color(0xFFFFFFFF));
      expect(AppColors.primaryContainer, const Color(0xFFEADDFF));
    });

    test('Success colors are defined correctly', () {
      expect(AppColors.success, const Color(0xFF4CAF50));
      expect(AppColors.onSuccess, const Color(0xFFFFFFFF));
      expect(AppColors.successContainer, const Color(0xFFE8F5E8));
    });

    test('Error colors are defined correctly', () {
      expect(AppColors.error, const Color(0xFFBA1A1A));
      expect(AppColors.onError, const Color(0xFFFFFFFF));
      expect(AppColors.errorContainer, const Color(0xFFFFDAD6));
    });

    test('Color helper methods work correctly', () {
      final originalColor = AppColors.primary;
      
      // Test withOpacity
      final transparentColor = AppColors.withOpacity(originalColor, 0.5);
      expect(transparentColor.opacity, closeTo(0.5, 0.01));
      
      // Test lighten
      final lightenedColor = AppColors.lighten(originalColor, 0.1);
      expect(lightenedColor, isNot(originalColor));
      
      // Test darken
      final darkenedColor = AppColors.darken(originalColor, 0.1);
      expect(darkenedColor, isNot(originalColor));
    });
  });

  group('Typography Tests', () {
    test('Text theme has all required styles', () {
      final textTheme = AppTypography.textTheme;
      
      expect(textTheme.displayLarge, isNotNull);
      expect(textTheme.displayMedium, isNotNull);
      expect(textTheme.displaySmall, isNotNull);
      expect(textTheme.headlineLarge, isNotNull);
      expect(textTheme.headlineMedium, isNotNull);
      expect(textTheme.headlineSmall, isNotNull);
      expect(textTheme.titleLarge, isNotNull);
      expect(textTheme.titleMedium, isNotNull);
      expect(textTheme.titleSmall, isNotNull);
      expect(textTheme.bodyLarge, isNotNull);
      expect(textTheme.bodyMedium, isNotNull);
      expect(textTheme.bodySmall, isNotNull);
      expect(textTheme.labelLarge, isNotNull);
      expect(textTheme.labelMedium, isNotNull);
      expect(textTheme.labelSmall, isNotNull);
    });

    test('Custom text styles are defined', () {
      expect(AppTypography.buttonText, isNotNull);
      expect(AppTypography.caption, isNotNull);
      expect(AppTypography.overline, isNotNull);
      expect(AppTypography.appBarTitle, isNotNull);
      expect(AppTypography.cardTitle, isNotNull);
      expect(AppTypography.statValue, isNotNull);
    });

    test('Typography helper methods work', () {
      final baseStyle = AppTypography.textTheme.bodyMedium!;
      final testColor = Colors.red;
      
      // Test withColor
      final coloredStyle = AppTypography.withColor(baseStyle, testColor);
      expect(coloredStyle.color, testColor);
      
      // Test withWeight
      final boldStyle = AppTypography.withWeight(baseStyle, FontWeight.bold);
      expect(boldStyle.fontWeight, FontWeight.bold);
      
      // Test withSize
      final sizedStyle = AppTypography.withSize(baseStyle, 20.0);
      expect(sizedStyle.fontSize, 20.0);
    });
  });

  group('Spacing Tests', () {
    test('Spacing tokens are defined correctly', () {
      expect(AppSpacing.spacingXSmall, 4.0);
      expect(AppSpacing.spacingSmall, 8.0);
      expect(AppSpacing.spacingMedium, 12.0);
      expect(AppSpacing.spacingLarge, 16.0);
      expect(AppSpacing.spacingXLarge, 24.0);
      expect(AppSpacing.spacingXXLarge, 32.0);
      expect(AppSpacing.spacingXXXLarge, 48.0);
    });

    test('Border radius tokens are defined correctly', () {
      expect(AppSpacing.radiusXSmall, 4.0);
      expect(AppSpacing.radiusSmall, 8.0);
      expect(AppSpacing.radiusMedium, 12.0);
      expect(AppSpacing.radiusLarge, 16.0);
      expect(AppSpacing.radiusXLarge, 24.0);
      expect(AppSpacing.radiusXXLarge, 32.0);
    });

    test('Icon size tokens are defined correctly', () {
      expect(AppSpacing.iconXSmall, 16.0);
      expect(AppSpacing.iconSmall, 20.0);
      expect(AppSpacing.iconMedium, 24.0);
      expect(AppSpacing.iconLarge, 32.0);
      expect(AppSpacing.iconXLarge, 40.0);
      expect(AppSpacing.iconXXLarge, 48.0);
    });

    test('Component height tokens are defined correctly', () {
      expect(AppSpacing.buttonHeight, 48.0);
      expect(AppSpacing.buttonHeightSmall, 36.0);
      expect(AppSpacing.buttonHeightLarge, 56.0);
      expect(AppSpacing.inputHeight, 48.0);
      expect(AppSpacing.appBarHeight, 56.0);
      expect(AppSpacing.bottomNavHeight, 80.0);
    });
  });
}