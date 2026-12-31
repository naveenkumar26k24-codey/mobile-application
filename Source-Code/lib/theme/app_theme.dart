import 'package:flutter/material.dart';

import 'app_spacing.dart';

abstract final class AppTheme {
  static const primary = Color(0xFF174A72);
  static const secondary = Color(0xFF147D7A);
  static const accent = Color(0xFFE0A128);
  static const success = Color(0xFF167456);
  static const warning = Color(0xFFB66A0E);
  static const danger = Color(0xFFB42318);
  static const _successDark = Color(0xFF79D9B7);
  static const _warningDark = Color(0xFFFFC45B);
  static const radius = 18.0;
  static const buttonRadius = 14.0;

  static Color successColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark ? _successDark : success;
  }

  static Color warningColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark ? _warningDark : warning;
  }

  static ThemeData get light => _build(
        brightness: Brightness.light,
        scaffold: const Color(0xFFF2F6F9),
        surface: Colors.white,
        foreground: const Color(0xFF172B3B),
        primary: const Color(0xFF174A72),
        secondary: const Color(0xFF147D7A),
        accent: const Color(0xFFE0A128),
        outline: const Color(0xFFD8E1E9),
      );

  static ThemeData get dark => _build(
        brightness: Brightness.dark,
        scaffold: const Color(0xFF0D1824),
        surface: const Color(0xFF142333),
        foreground: const Color(0xFFEAF1F6),
        primary: const Color(0xFF91C8E8),
        secondary: const Color(0xFF82D4C0),
        accent: const Color(0xFFFFC45B),
        outline: const Color(0xFF33485B),
      );

  static ThemeData _build({
    required Brightness brightness,
    required Color scaffold,
    required Color surface,
    required Color foreground,
    required Color primary,
    required Color secondary,
    required Color accent,
    required Color outline,
  }) {
    final seedScheme = ColorScheme.fromSeed(
      seedColor: AppTheme.primary,
      brightness: brightness,
    );
    final colors = seedScheme.copyWith(
      primary: primary,
      onPrimary: brightness == Brightness.light ? Colors.white : const Color(0xFF102536),
      secondary: secondary,
      tertiary: accent,
      error: brightness == Brightness.light ? danger : const Color(0xFFFFB4AB),
      surface: surface,
      onSurface: foreground,
      outline: outline,
      surfaceTint: primary,
    );
    final textTheme = Typography.material2021(platform: TargetPlatform.android)
        .black
        .apply(bodyColor: foreground, displayColor: foreground)
        .copyWith(
          headlineSmall: const TextStyle(
            fontSize: 26,
            height: 1.2,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.4,
          ).copyWith(color: foreground),
          titleLarge: const TextStyle(
            fontSize: 20,
            height: 1.25,
            fontWeight: FontWeight.w700,
          ).copyWith(color: foreground),
          titleMedium: const TextStyle(
            fontSize: 16,
            height: 1.35,
            fontWeight: FontWeight.w700,
          ).copyWith(color: foreground),
        );
    final panelBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(radius),
      borderSide: BorderSide(color: outline),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colors,
      scaffoldBackgroundColor: scaffold,
      textTheme: textTheme,
      visualDensity: VisualDensity.standard,
      appBarTheme: AppBarTheme(
        backgroundColor: scaffold,
        foregroundColor: foreground,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: surface,
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radius),
          side: BorderSide(color: outline.withValues(alpha: 0.65)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surface,
        hintStyle: TextStyle(color: colors.onSurfaceVariant),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.large,
          vertical: AppSpacing.medium,
        ),
        border: panelBorder,
        enabledBorder: panelBorder,
        focusedBorder: panelBorder.copyWith(
          borderSide: BorderSide(color: primary, width: 1.6),
        ),
        errorBorder: panelBorder.copyWith(
          borderSide: BorderSide(color: colors.error),
        ),
        focusedErrorBorder: panelBorder.copyWith(
          borderSide: BorderSide(color: colors.error, width: 1.6),
        ),
      ),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: primary,
        selectionColor: primary.withValues(alpha: 0.2),
        selectionHandleColor: primary,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: ButtonStyle(
          minimumSize: const WidgetStatePropertyAll(Size(48, 48)),
          padding: const WidgetStatePropertyAll(
            EdgeInsets.symmetric(
              horizontal: AppSpacing.large,
              vertical: AppSpacing.medium,
            ),
          ),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(buttonRadius),
            ),
          ),
          textStyle: const WidgetStatePropertyAll(
            TextStyle(fontWeight: FontWeight.w700, letterSpacing: 0.1),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(48, 48),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.large,
            vertical: AppSpacing.medium,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(buttonRadius),
          ),
          side: BorderSide(color: outline),
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: const Size(44, 44),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.medium,
            vertical: AppSpacing.small,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(buttonRadius),
          ),
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(48, 48),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.large,
            vertical: AppSpacing.medium,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(buttonRadius),
          ),
          elevation: 1,
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          minimumSize: const Size(44, 44),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(buttonRadius),
          ),
        ),
      ),
      searchBarTheme: SearchBarThemeData(
        elevation: const WidgetStatePropertyAll(0),
        backgroundColor: WidgetStatePropertyAll(surface),
        surfaceTintColor: const WidgetStatePropertyAll(Colors.transparent),
        side: WidgetStatePropertyAll(BorderSide(color: outline)),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(radius)),
        ),
        padding: const WidgetStatePropertyAll(
          EdgeInsets.symmetric(horizontal: AppSpacing.large),
        ),
        textStyle: WidgetStatePropertyAll(TextStyle(color: foreground)),
        hintStyle: WidgetStatePropertyAll(
          TextStyle(color: colors.onSurfaceVariant),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: surface,
        indicatorColor: colors.secondaryContainer,
        elevation: 0,
        height: 72,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          return TextStyle(
            fontSize: 12,
            fontWeight: states.contains(WidgetState.selected)
                ? FontWeight.w700
                : FontWeight.w500,
          );
        }),
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: surface,
        indicatorColor: colors.secondaryContainer,
        selectedIconTheme: IconThemeData(color: colors.onSecondaryContainer),
        unselectedIconTheme: IconThemeData(color: colors.onSurfaceVariant),
        selectedLabelTextStyle: TextStyle(
          color: foreground,
          fontWeight: FontWeight.w700,
        ),
      ),
      listTileTheme: ListTileThemeData(
        iconColor: colors.onSurfaceVariant,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.large,
        ),
        minLeadingWidth: 40,
      ),
      dividerTheme: DividerThemeData(
        color: outline.withValues(alpha: 0.7),
        thickness: 1,
        space: 1,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: colors.surfaceContainerHighest,
        side: BorderSide(color: outline.withValues(alpha: 0.7)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        labelStyle: TextStyle(color: foreground, fontWeight: FontWeight.w600),
      ),
    );
  }
}
