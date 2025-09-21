# Visual QA Checklist

## Theme System

### Light Theme
- [ ] Primary colors display correctly (purple #6750A4)
- [ ] Secondary colors display correctly (gray #625B71)
- [ ] Success colors display correctly (green #4CAF50)
- [ ] Error colors display correctly (red #BA1A1A)
- [ ] Warning colors display correctly (orange #FF9800)
- [ ] Info colors display correctly (blue #2196F3)
- [ ] Surface colors are appropriate for light mode
- [ ] Text colors have sufficient contrast (4.5:1 minimum)
- [ ] Background colors are not too bright or harsh

### Dark Theme
- [ ] Primary colors display correctly (light purple #D0BCFF)
- [ ] Secondary colors display correctly (light gray #CCC2DC)
- [ ] Success colors display correctly (light green)
- [ ] Error colors display correctly (light red)
- [ ] Warning colors display correctly (light orange)
- [ ] Info colors display correctly (light blue)
- [ ] Surface colors are appropriate for dark mode
- [ ] Text colors have sufficient contrast (4.5:1 minimum)
- [ ] Background colors are not too dark or harsh

### Theme Toggle
- [ ] Theme toggle button is visible and accessible
- [ ] Toggle between light/dark/system modes works
- [ ] Theme preference persists across app restarts
- [ ] System mode follows device theme correctly
- [ ] All UI elements adapt to theme changes
- [ ] Animations work in both themes

## Typography

### Font Scaling
- [ ] Text scales properly with system font size settings
- [ ] Minimum font size is readable (12sp minimum)
- [ ] Maximum font size doesn't break layout (24sp maximum)
- [ ] Line heights adjust appropriately
- [ ] Text doesn't overflow containers

### Text Styles
- [ ] Display styles (Large, Medium, Small) are distinct
- [ ] Headline styles (Large, Medium, Small) are distinct
- [ ] Title styles (Large, Medium, Small) are distinct
- [ ] Body styles (Large, Medium, Small) are distinct
- [ ] Label styles (Large, Medium, Small) are distinct
- [ ] Custom styles (button, caption, overline) are distinct

### Readability
- [ ] Text contrast meets WCAG AA standards (4.5:1)
- [ ] Text contrast meets WCAG AAA standards (7:1) where possible
- [ ] Font weights are appropriate for content hierarchy
- [ ] Letter spacing is comfortable for reading
- [ ] Line height provides good readability

## Spacing & Layout

### Spacing Tokens
- [ ] XSmall spacing (4px) is used for tight spacing
- [ ] Small spacing (8px) is used for compact spacing
- [ ] Medium spacing (12px) is used for standard spacing
- [ ] Large spacing (16px) is used for comfortable spacing
- [ ] XLarge spacing (24px) is used for section spacing
- [ ] XXLarge spacing (32px) is used for major spacing
- [ ] XXXLarge spacing (48px) is used for page spacing

### Border Radius
- [ ] XSmall radius (4px) is used for small elements
- [ ] Small radius (8px) is used for buttons and inputs
- [ ] Medium radius (12px) is used for cards and containers
- [ ] Large radius (16px) is used for modals and sheets
- [ ] XLarge radius (24px) is used for special containers
- [ ] XXLarge radius (32px) is used for large containers

### Component Heights
- [ ] Button height (48px) is comfortable for touch
- [ ] Small button height (36px) is appropriate for compact areas
- [ ] Large button height (56px) is appropriate for primary actions
- [ ] Input height (48px) matches button height
- [ ] App bar height (56px) follows Material Design
- [ ] Bottom nav height (80px) accommodates labels

## Animations

### Onboarding Animations
- [ ] Slide transitions are smooth and natural
- [ ] Icon animations are engaging but not distracting
- [ ] Lottie animations load and play correctly
- [ ] Fallback animations work when Lottie fails
- [ ] Progress indicators animate smoothly
- [ ] Page transitions feel responsive

### Confetti Animation
- [ ] Confetti animation plays on win events
- [ ] Animation is celebratory but not overwhelming
- [ ] Full-screen overlay works correctly
- [ ] Success message is clearly visible
- [ ] Animation completes and dismisses properly
- [ ] Fallback animation works when Lottie fails

### Wallet Burst Animation
- [ ] Coin burst animation plays on balance increase
- [ ] Amount display is clearly visible
- [ ] Animation timing feels natural
- [ ] Full-screen overlay works correctly
- [ ] Success message is clearly visible
- [ ] Animation completes and dismisses properly

### Odds Slider Animation
- [ ] Slider responds smoothly to touch
- [ ] Pulse animation triggers on value change
- [ ] Glow effect is subtle but noticeable
- [ ] Thumb animation is smooth
- [ ] Value display updates in real-time
- [ ] Lottie integration works when available

## Reusable Widgets

### AsyncCard
- [ ] Loading state displays spinner correctly
- [ ] Error state shows error message and retry button
- [ ] Empty state shows appropriate message and icon
- [ ] Card elevation and shadows look good
- [ ] Tap animation feels responsive
- [ ] Accessibility labels are present

### StatPill
- [ ] Different sizes (small, medium, large) are distinct
- [ ] Different variants (filled, outlined, elevated) are distinct
- [ ] Icons display correctly
- [ ] Trend indicators work when enabled
- [ ] Colors adapt to theme
- [ ] Accessibility labels are present

### AnimatedFollowButton
- [ ] Button animates between follow/following states
- [ ] Width animation is smooth
- [ ] Color transition is natural
- [ ] Icon rotation is smooth
- [ ] Loading state displays spinner
- [ ] Different sizes work correctly
- [ ] Accessibility labels are present

## Global Components

### Toast Notifications
- [ ] Success toasts show green colors
- [ ] Error toasts show red colors
- [ ] Warning toasts show orange colors
- [ ] Info toasts show blue colors
- [ ] Toast positioning is correct (top/bottom)
- [ ] Toast animations are smooth
- [ ] Dismiss functionality works
- [ ] Action buttons work when present

### Error Handling
- [ ] Network errors show appropriate messages
- [ ] Authentication errors show helpful messages
- [ ] Validation errors are clear and actionable
- [ ] Business logic errors are user-friendly
- [ ] Error boundaries catch widget errors
- [ ] Fallback UI is functional and clear

## Accessibility

### Screen Reader Support
- [ ] All interactive elements have semantic labels
- [ ] Button labels are descriptive
- [ ] Image alt text is meaningful
- [ ] Form labels are associated with inputs
- [ ] Navigation landmarks are defined
- [ ] Live regions update appropriately

### Visual Accessibility
- [ ] Color contrast meets WCAG standards
- [ ] Focus indicators are visible
- [ ] Touch targets are at least 44x44 points
- [ ] Text can be scaled up to 200%
- [ ] Motion respects reduced motion preferences
- [ ] High contrast mode is supported

### Motor Accessibility
- [ ] Swipe gestures have tap alternatives
- [ ] Double-tap actions are not required
- [ ] Timeout actions can be extended
- [ ] Voice control works with semantic labels
- [ ] Switch control navigation is logical
- [ ] Keyboard navigation is complete

## Performance

### Animation Performance
- [ ] Animations run at 60fps on mid-range devices
- [ ] Lottie animations don't cause frame drops
- [ ] Complex animations can be disabled
- [ ] Memory usage doesn't increase during animations
- [ ] Battery usage is reasonable during animations

### Loading Performance
- [ ] App startup time is under 3 seconds
- [ ] Page transitions are under 300ms
- [ ] Image loading doesn't block UI
- [ ] Lazy loading works correctly
- [ ] Memory usage is stable over time

## Edge Cases

### Animation Fallbacks
- [ ] Static images display when Lottie fails to load
- [ ] Graceful degradation when animations are disabled
- [ ] Error states are handled properly
- [ ] Network failures don't break animations
- [ ] Low memory situations are handled

### Theme Edge Cases
- [ ] Theme changes during animations work
- [ ] System theme changes are handled
- [ ] Custom themes work correctly
- [ ] High contrast mode is supported
- [ ] Reduced motion preferences are respected

### Device Variations
- [ ] Small screens (320px) work correctly
- [ ] Large screens (tablets) work correctly
- [ ] Different aspect ratios work correctly
- [ ] Orientation changes work correctly
- [ ] Different pixel densities work correctly

## Testing Checklist

### Manual Testing
- [ ] Test on physical devices (iOS and Android)
- [ ] Test with different screen sizes
- [ ] Test with different accessibility settings
- [ ] Test with different network conditions
- [ ] Test with different system themes
- [ ] Test with different font sizes

### Automated Testing
- [ ] Widget tests pass for all components
- [ ] Theme tests verify color schemes
- [ ] Animation tests verify timing and states
- [ ] Accessibility tests verify semantic labels
- [ ] Performance tests verify frame rates
- [ ] Integration tests verify user flows

## Sign-off

- [ ] All visual elements meet design specifications
- [ ] All animations are smooth and purposeful
- [ ] All accessibility requirements are met
- [ ] All edge cases are handled gracefully
- [ ] Performance is acceptable on target devices
- [ ] Code quality meets project standards

**QA Tester:** _________________ **Date:** _________________

**Developer:** _________________ **Date:** _________________

**Designer:** _________________ **Date:** _________________

