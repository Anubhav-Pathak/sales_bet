# App Theme Structure

This directory contains the centralized theme configuration for the Next Era Sales Bet app. The theme is organized into separate files for better maintainability and organization.

## File Structure

```
lib/core/theme/
├── theme.dart                 # Main export file
├── app_theme.dart            # Main theme configuration
├── app_colors.dart           # Color definitions
├── app_text_styles.dart      # Text style definitions
├── app_button_themes.dart    # Button theme configurations
├── app_input_themes.dart     # Input decoration themes
└── README.md                 # This documentation
```

## Usage

### Import the theme
```dart
import 'package:your_app/core/theme/theme.dart';
```

### Use in MaterialApp
```dart
MaterialApp(
  theme: AppTheme.lightTheme,
  darkTheme: AppTheme.darkTheme,
  themeMode: ThemeMode.system,
  // ... other properties
)
```

### Access colors
```dart
Container(
  color: AppColors.primary,
  child: Text(
    'Hello World',
    style: AppTextStyles.headlineMedium,
  ),
)
```

### Use custom button styles
```dart
ElevatedButton(
  style: AppButtonThemes.primaryButtonStyle,
  onPressed: () {},
  child: Text('Primary Button'),
)
```

### Use custom input decorations
```dart
TextField(
  decoration: AppInputThemes.primaryInputDecoration(
    labelText: 'Email',
    hintText: 'Enter your email',
  ),
)
```

## Theme Components

### AppColors
- **Primary Colors**: Blue-based color scheme
- **Secondary Colors**: Teal accent colors
- **Status Colors**: Success, warning, error, info
- **Neutral Colors**: Grays, whites, blacks
- **Specialized Colors**: Stream status, challenge status, team colors
- **Dark Theme Colors**: Dark mode specific colors

### AppTextStyles
- **Material 3 Typography**: Follows Material Design 3 guidelines
- **Display Styles**: Large display text
- **Headline Styles**: Section headers
- **Title Styles**: Card titles and important text
- **Body Styles**: Regular content text
- **Label Styles**: Small labels and captions
- **Custom Styles**: App-specific text styles for streams, challenges, teams

### AppButtonThemes
- **Light Theme**: Standard button styles for light mode
- **Dark Theme**: Button styles optimized for dark mode
- **Custom Styles**: Specialized button styles (primary, secondary, success, error, warning)
- **Icon Buttons**: Icon button theme configurations
- **Floating Action Buttons**: FAB theme configurations

### AppInputThemes
- **Light Theme**: Input decoration for light mode
- **Dark Theme**: Input decoration for dark mode
- **Custom Decorations**: Specialized input styles (search, chat, primary)
- **Consistent Styling**: Unified border radius, padding, and colors

## Features

### Material 3 Support
- Full Material 3 design system implementation
- Dynamic color support
- Modern typography scale
- Enhanced accessibility

### Dark Mode Support
- Complete dark theme implementation
- Automatic system theme detection
- Optimized colors for dark backgrounds
- Consistent contrast ratios

### Customization
- Easy color customization through AppColors
- Flexible text style system
- Reusable component themes
- Consistent design tokens

### Performance
- Efficient theme loading
- Minimal rebuilds
- Optimized color calculations
- Cached theme data

## Best Practices

1. **Use Theme Colors**: Always use colors from AppColors instead of hardcoded values
2. **Consistent Text Styles**: Use predefined text styles for consistency
3. **Theme-Aware Components**: Make components responsive to theme changes
4. **Accessibility**: Ensure proper contrast ratios and text sizes
5. **Performance**: Avoid creating new theme objects in build methods

## Adding New Colors

1. Add the color to `AppColors` class
2. Document the color's purpose
3. Use consistent naming conventions
4. Consider both light and dark variants

## Adding New Text Styles

1. Add the style to `AppTextStyles` class
2. Follow Material 3 typography guidelines
3. Include both light and dark variants
4. Use semantic naming (e.g., `buttonText`, `errorText`)

## Adding New Button Styles

1. Add the style to `AppButtonThemes` class
2. Follow Material 3 button guidelines
3. Include both light and dark variants
4. Use consistent padding and border radius

## Maintenance

- Keep colors consistent across the app
- Update themes when Material Design guidelines change
- Test both light and dark modes
- Ensure accessibility compliance
- Document any breaking changes
