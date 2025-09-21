import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/services/theme_service.dart';

class ThemeToggleButton extends StatelessWidget {
  final ThemeService themeService;
  final ThemeToggleButtonSize size;
  final ThemeToggleButtonVariant variant;
  final String? semanticLabel;

  const ThemeToggleButton({
    super.key,
    required this.themeService,
    this.size = ThemeToggleButtonSize.medium,
    this.variant = ThemeToggleButtonVariant.icon,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: themeService,
      builder: (context, child) {
        return Semantics(
          label: semanticLabel ?? 'Toggle theme (${themeService.themeModeName})',
          button: true,
          child: _buildButton(context),
        );
      },
    );
  }

  Widget _buildButton(BuildContext context) {
    switch (variant) {
      case ThemeToggleButtonVariant.icon:
        return _buildIconButton(context);
      case ThemeToggleButtonVariant.switchButton:
        return _buildSwitchButton(context);
      case ThemeToggleButtonVariant.dropdown:
        return _buildDropdownButton(context);
    }
  }

  Widget _buildIconButton(BuildContext context) {
    final dimensions = _getDimensions();
    
    return IconButton(
      onPressed: themeService.toggleTheme,
      icon: AnimatedSwitcher(
        duration: AppSpacing.animationMedium,
        child: Icon(
          themeService.themeModeIcon,
          key: ValueKey(themeService.themeMode),
          size: dimensions.iconSize,
        ),
      ),
      tooltip: 'Toggle theme (${themeService.themeModeName})',
      style: IconButton.styleFrom(
        padding: dimensions.padding,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(dimensions.borderRadius),
        ),
      ),
    );
  }

  Widget _buildSwitchButton(BuildContext context) {
    final theme = Theme.of(context);
    final dimensions = _getDimensions();
    
    return Container(
      padding: dimensions.padding,
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(dimensions.borderRadius),
        border: Border.all(
          color: theme.colorScheme.outline,
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.light_mode,
            size: dimensions.iconSize,
            color: themeService.isLightMode 
                ? AppColors.primary 
                : theme.colorScheme.onSurfaceVariant,
          ),
          const SizedBox(width: AppSpacing.spacingSmall),
          Switch(
            value: themeService.isDarkMode,
            onChanged: (_) => themeService.toggleTheme(),
            activeColor: AppColors.primary,
          ),
          const SizedBox(width: AppSpacing.spacingSmall),
          Icon(
            Icons.dark_mode,
            size: dimensions.iconSize,
            color: themeService.isDarkMode 
                ? AppColors.primary 
                : theme.colorScheme.onSurfaceVariant,
          ),
        ],
      ),
    );
  }

  Widget _buildDropdownButton(BuildContext context) {
    final theme = Theme.of(context);
    final dimensions = _getDimensions();
    
    return Container(
      padding: dimensions.padding,
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(dimensions.borderRadius),
        border: Border.all(
          color: theme.colorScheme.outline,
          width: 1,
        ),
      ),
      child: PopupMenuButton<ThemeMode>(
        initialValue: themeService.themeMode,
        onSelected: themeService.setThemeMode,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              themeService.themeModeIcon,
              size: dimensions.iconSize,
              color: theme.colorScheme.onSurface,
            ),
            const SizedBox(width: AppSpacing.spacingSmall),
            Text(
              themeService.themeModeName,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurface,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(width: AppSpacing.spacingXSmall),
            Icon(
              Icons.arrow_drop_down,
              size: dimensions.iconSize,
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ],
        ),
        itemBuilder: (context) => [
          PopupMenuItem(
            value: ThemeMode.light,
            child: Row(
              children: [
                Icon(
                  Icons.light_mode,
                  color: theme.colorScheme.onSurface,
                ),
                const SizedBox(width: AppSpacing.spacingSmall),
                const Text('Light'),
              ],
            ),
          ),
          PopupMenuItem(
            value: ThemeMode.dark,
            child: Row(
              children: [
                Icon(
                  Icons.dark_mode,
                  color: theme.colorScheme.onSurface,
                ),
                const SizedBox(width: AppSpacing.spacingSmall),
                const Text('Dark'),
              ],
            ),
          ),
          PopupMenuItem(
            value: ThemeMode.system,
            child: Row(
              children: [
                Icon(
                  Icons.brightness_auto,
                  color: theme.colorScheme.onSurface,
                ),
                const SizedBox(width: AppSpacing.spacingSmall),
                const Text('System'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  _ButtonDimensions _getDimensions() {
    switch (size) {
      case ThemeToggleButtonSize.small:
        return _ButtonDimensions(
          iconSize: AppSpacing.iconSmall,
          padding: const EdgeInsets.all(AppSpacing.spacingSmall),
          borderRadius: AppSpacing.radiusSmall,
        );
      case ThemeToggleButtonSize.medium:
        return _ButtonDimensions(
          iconSize: AppSpacing.iconMedium,
          padding: const EdgeInsets.all(AppSpacing.spacingMedium),
          borderRadius: AppSpacing.radiusMedium,
        );
      case ThemeToggleButtonSize.large:
        return _ButtonDimensions(
          iconSize: AppSpacing.iconLarge,
          padding: const EdgeInsets.all(AppSpacing.spacingLarge),
          borderRadius: AppSpacing.radiusLarge,
        );
    }
  }
}

// Enums
enum ThemeToggleButtonSize { small, medium, large }
enum ThemeToggleButtonVariant { icon, switchButton, dropdown }

// Helper class
class _ButtonDimensions {
  final double iconSize;
  final EdgeInsets padding;
  final double borderRadius;

  const _ButtonDimensions({
    required this.iconSize,
    required this.padding,
    required this.borderRadius,
  });
}

// Theme toggle widget for app bar
class AppBarThemeToggle extends StatelessWidget {
  final ThemeService themeService;

  const AppBarThemeToggle({
    super.key,
    required this.themeService,
  });

  @override
  Widget build(BuildContext context) {
    return ThemeToggleButton(
      themeService: themeService,
      size: ThemeToggleButtonSize.medium,
      variant: ThemeToggleButtonVariant.icon,
      semanticLabel: 'Toggle theme',
    );
  }
}

// Theme toggle widget for settings
class SettingsThemeToggle extends StatelessWidget {
  final ThemeService themeService;

  const SettingsThemeToggle({
    super.key,
    required this.themeService,
  });

  @override
  Widget build(BuildContext context) {
    return ThemeToggleButton(
      themeService: themeService,
      size: ThemeToggleButtonSize.large,
      variant: ThemeToggleButtonVariant.dropdown,
      semanticLabel: 'Select theme mode',
    );
  }
}
