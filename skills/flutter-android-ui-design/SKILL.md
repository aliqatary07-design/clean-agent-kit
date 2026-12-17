---
name: flutter-android-ui-design
description: Strict Material 3 UI rules for Flutter/Android projects - theming, layout, touch targets, overflow prevention, and mandatory Loading/Empty/Error/Content states. Use whenever working inside a Flutter or Dart project.
---

# Flutter Android UI Design

Strict rules for every Flutter/Android UI change. If a project already has
its own design-system token layer (for example a ThemeExtension), treat
those tokens as the project's ColorScheme source of truth and never invent
a competing palette; the theme rules below still apply through that layer.

## Theming (Material 3)

- Always enable Material 3: `useMaterial3: true` in every `ThemeData`.
- Build schemes with `ColorScheme.fromSeed` (light and dark variants from
  the same seed), unless the project defines token-based schemes:
  ```dart
  final light = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: ..., brightness: Brightness.light),
  );
  final dark = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: ..., brightness: Brightness.dark),
  );
  ```
- Support Light/Dark via `theme`, `darkTheme`, and
  `themeMode: ThemeMode.system` (user preference may override system only
  when the project already implements that setting).
- Zero hardcoded colors or text styles in widgets. Always read:
  - `Theme.of(context).colorScheme` for colors.
  - `Theme.of(context).textTheme` for text styles.
- Never write inline `Color(0xFF...)`, `Colors.red`, `TextStyle(fontSize:...)`
  literals in feature widgets. Colors and styles belong in theme/token
  definitions only. Semantic exceptions (chart up/down colors, status
  colors) must come from named theme extension tokens, not literals.
- Derive `copyWith` variants from textTheme/colorScheme entries instead of
  constructing new styles from scratch.

## Layout and Android polish

- Wrap every top-level screen body in `SafeArea` (or use a Scaffold/AppBar
  combination that guarantees safe insets on notched devices).
- Spacing discipline: use only 4.0/8.0 multiples (4, 8, 12, 16, 24, 32, 48).
  No arbitrary magic numbers such as 6, 10, 14, 18, or 20 for padding/gaps
  unless they come from a project spacing token.
- Minimum touch target: 48x48 dp for every tappable element
  (`IconButton`, list tiles, chips, custom tap regions). Never ship a
  tappable element smaller than 48 dp in either dimension.
- Back navigation: use `PopScope` (with `canPop` / `onPopInvokedWithResult`)
  for any screen that intercepts the Android back button (unsaved changes,
  exit confirmations, multi-step flows). Do not use deprecated
  `WillPopScope`.
- Text fields must set a correct `keyboardType` and `textInputAction`
  (for example `TextInputAction.done`/`next`, `TextInputType.emailAddress`).
- Dismiss the keyboard on tap outside fields: wrap screens in
  `GestureDetector(onTap: () => FocusScope.of(context).unfocus(), ...)`
  or an equivalent `FocusManager` dismissal.
- Prevent `RenderFlex` overflow strictly:
  - Wrap flexible text in `Expanded`/`Flexible`.
  - Set `overflow: TextOverflow.ellipsis` (and `maxLines`) on any text that
    can be truncated.
  - Put unbounded content in scrollable containers (`ListView`,
    `CustomScrollView`, `SingleChildScrollView`) instead of fixed-height
    `Column`/`Row` stacks.
  - Test layouts at small widths (about 320-360 dp) and large system font
    scale before finishing.

## Mandatory four UI states

Every data-driven screen must implement all four states. Never render a
blank screen or a bare spinner as the only loading treatment.

1. Loading: shimmer/skeleton placeholder matching the final layout, or a
   progress indicator for short operations. Reserve layout space so content
   does not jump when data arrives.
2. Empty: an icon (Material `Icons.*`) plus a clear message plus one primary
   action button (create, refresh, navigate). No emoji, no bare text.
3. Error: a clear, non-technical message (no raw exception text, no stack
   traces, no status codes shown to the user) plus a Retry action wired to
   re-run the load.
4. Content: the loaded UI, cross-faded/animated between states with
   `AnimatedSwitcher` (keyed children per state) so transitions stay smooth.

Model state explicitly (sealed class / enum / AsyncValue pattern matching
following the project's state management) instead of scattering nullable
booleans. A screen missing any of the four states is not done.

## Verification

- Run `flutter analyze` after UI edits (see strict-code-quality skill).
- Check the screen in light and dark mode and at a large font scale.
