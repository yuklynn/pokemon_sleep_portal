import "package:flutter/material.dart";

class MaterialTheme {
  final TextTheme textTheme;

  const MaterialTheme(this.textTheme);

  static ColorScheme lightScheme() {
    return const ColorScheme(
      brightness: Brightness.light,

      primary: Color(0xFF469FFE),
      surfaceTint: Color(0xFF469FFE),
      onPrimary: Color(0xFFFFFFFF),
      primaryContainer: Color(0xFFD9ECFF),
      onPrimaryContainer: Color(0xFF00325C),

      secondary: Color(0xFF25D86B),
      onSecondary: Color(0xFFFFFFFF),
      secondaryContainer: Color(0xFFD8F9E5),
      onSecondaryContainer: Color(0xFF00391A),

      tertiary: Color(0xFFF6B84B),
      onTertiary: Color(0xFFFFFFFF),
      tertiaryContainer: Color(0xFFFFE7BF),
      onTertiaryContainer: Color(0xFF5B3A00),

      error: Color(0xFFBA1A1A),
      onError: Color(0xFFFFFFFF),
      errorContainer: Color(0xFFFFDAD6),
      onErrorContainer: Color(0xFF410002),

      surface: Color(0xFFF7F8FA),
      onSurface: Color(0xFF4A5568),
      onSurfaceVariant: Color(0xFF738091),

      outline: Color(0xFFBFC8D4),
      outlineVariant: Color(0xFFDDE4EC),

      shadow: Color(0xFF000000),
      scrim: Color(0xFF000000),

      inverseSurface: Color(0xFF2F3440),
      inversePrimary: Color(0xFFA7D2FF),

      primaryFixed: Color(0xFFD9ECFF),
      onPrimaryFixed: Color(0xFF001D36),
      primaryFixedDim: Color(0xFFA7D2FF),
      onPrimaryFixedVariant: Color(0xFF1F6CB4),

      secondaryFixed: Color(0xFFD8F9E5),
      onSecondaryFixed: Color(0xFF00210E),
      secondaryFixedDim: Color(0xFF9EF0C1),
      onSecondaryFixedVariant: Color(0xFF00692D),

      tertiaryFixed: Color(0xFFFFE7BF),
      onTertiaryFixed: Color(0xFF2C1700),
      tertiaryFixedDim: Color(0xFFFFD182),
      onTertiaryFixedVariant: Color(0xFF9E6A00),

      surfaceDim: Color(0xFFE3E8EE),
      surfaceBright: Color(0xFFFFFFFF),
      surfaceContainerLowest: Color(0xFFFFFFFF),
      surfaceContainerLow: Color(0xFFFDFDFE),
      surfaceContainer: Color(0xFFF7F8FA),
      surfaceContainerHigh: Color(0xFFF0F3F7),
      surfaceContainerHighest: Color(0xFFE9EDF3),
    );
  }

  ThemeData light() {
    return theme(lightScheme());
  }

  static ColorScheme darkScheme() {
    return const ColorScheme(
      brightness: Brightness.dark,

      primary: Color(0xFF8FC8FF),
      surfaceTint: Color(0xFF8FC8FF),
      onPrimary: Color(0xFF00325C),
      primaryContainer: Color(0xFF1F6CB4),
      onPrimaryContainer: Color(0xFFD9ECFF),

      secondary: Color(0xFF6DE89D),
      onSecondary: Color(0xFF00391A),
      secondaryContainer: Color(0xFF00692D),
      onSecondaryContainer: Color(0xFFD8F9E5),

      tertiary: Color(0xFFFFD182),
      onTertiary: Color(0xFF5B3A00),
      tertiaryContainer: Color(0xFF9E6A00),
      onTertiaryContainer: Color(0xFFFFE7BF),

      error: Color(0xFFFFB4AB),
      onError: Color(0xFF690005),
      errorContainer: Color(0xFF93000A),
      onErrorContainer: Color(0xFFFFDAD6),

      surface: Color(0xFF171C24),
      onSurface: Color(0xFFE6EBF2),
      onSurfaceVariant: Color(0xFFC3CAD4),

      outline: Color(0xFF8B93A0),
      outlineVariant: Color(0xFF434A56),

      shadow: Color(0xFF000000),
      scrim: Color(0xFF000000),

      inverseSurface: Color(0xFFE6EBF2),
      inversePrimary: Color(0xFF469FFE),

      primaryFixed: Color(0xFFD9ECFF),
      onPrimaryFixed: Color(0xFF001D36),
      primaryFixedDim: Color(0xFFA7D2FF),
      onPrimaryFixedVariant: Color(0xFF1F6CB4),

      secondaryFixed: Color(0xFFD8F9E5),
      onSecondaryFixed: Color(0xFF00210E),
      secondaryFixedDim: Color(0xFF9EF0C1),
      onSecondaryFixedVariant: Color(0xFF00692D),

      tertiaryFixed: Color(0xFFFFE7BF),
      onTertiaryFixed: Color(0xFF2C1700),
      tertiaryFixedDim: Color(0xFFFFD182),
      onTertiaryFixedVariant: Color(0xFF9E6A00),

      surfaceDim: Color(0xFF10141B),
      surfaceBright: Color(0xFF2A303A),
      surfaceContainerLowest: Color(0xFF0D1118),
      surfaceContainerLow: Color(0xFF171C24),
      surfaceContainer: Color(0xFF1D232D),
      surfaceContainerHigh: Color(0xFF252C36),
      surfaceContainerHighest: Color(0xFF2E3642),
    );
  }

  ThemeData dark() {
    return theme(darkScheme());
  }

  ThemeData theme(ColorScheme colorScheme) => ThemeData(
    useMaterial3: true,
    brightness: colorScheme.brightness,
    colorScheme: colorScheme,
    textTheme: textTheme.apply(
      bodyColor: colorScheme.onSurface,
      displayColor: colorScheme.onSurface,
    ),
    scaffoldBackgroundColor: colorScheme.surface,
    canvasColor: colorScheme.surface,
  );

  List<ExtendedColor> get extendedColors => [];
}

class ExtendedColor {
  final Color seed, value;
  final ColorFamily light;
  final ColorFamily dark;

  const ExtendedColor({
    required this.seed,
    required this.value,
    required this.light,
    required this.dark,
  });
}

class ColorFamily {
  const ColorFamily({
    required this.color,
    required this.onColor,
    required this.colorContainer,
    required this.onColorContainer,
  });

  final Color color;
  final Color onColor;
  final Color colorContainer;
  final Color onColorContainer;
}
