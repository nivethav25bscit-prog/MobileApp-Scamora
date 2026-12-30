import 'package:material_ui/material_ui.dart';

/// Official Scamora color palette.
abstract final class ScamoraColors {
  static const Color midnightBlack = Color(0xFF05090D);
  static const Color deepNavy = Color(0xFF061B2B);
  static const Color emeraldGreen = Color(0xFF00C98B);
  static const Color electricBlue = Color(0xFF087BC2);
  static const Color neonCyan = Color(0xFF19D9F2);
  static const Color skyBlue = Color(0xFF69CFFF);
  static const Color white = Color(0xFFFFFFFF);
  static const Color warningYellow = Color(0xFFFFD54F);
  static const Color dangerRed = Color(0xFFFF647C);

  // Derived surface and text tokens for high-contrast dark UI.
  static const Color surfaceElevated = Color(0xFF0B253A);
  static const Color borderSubtle = Color(0xFF133854);
  static const Color textSecondary = Color(0xFFB3D4E8);
  static const Color textMuted = Color(0xFF7FA3BC);
}

/// Spacing scale in logical pixels.
abstract final class ScamoraSpacing {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static const double xxl = 48.0;
}

/// Border radius tokens in logical pixels.
abstract final class ScamoraRadius {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 12.0;
  static const double lg = 16.0;
  static const double xl = 24.0;
  static const double full = 999.0;

  static final BorderRadius card = BorderRadius.circular(lg);
  static final BorderRadius button = BorderRadius.circular(md);
  static final BorderRadius input = BorderRadius.circular(md);
  static final BorderRadius pill = BorderRadius.circular(full);
}

/// Elevation and glow shadow presets.
abstract final class ScamoraShadows {
  static const List<BoxShadow> sm = [
    BoxShadow(
      color: Color(0x40000000),
      blurRadius: 6,
      offset: Offset(0, 2),
    ),
  ];

  static const List<BoxShadow> md = [
    BoxShadow(
      color: Color(0x59000000),
      blurRadius: 12,
      offset: Offset(0, 4),
    ),
  ];

  static const List<BoxShadow> lg = [
    BoxShadow(
      color: Color(0x73000000),
      blurRadius: 24,
      offset: Offset(0, 8),
    ),
  ];

  static const List<BoxShadow> cyanGlow = [
    BoxShadow(
      color: Color(0x4019D9F2),
      blurRadius: 16,
      offset: Offset(0, 4),
    ),
  ];

  static const List<BoxShadow> emeraldGlow = [
    BoxShadow(
      color: Color(0x4000C98B),
      blurRadius: 16,
      offset: Offset(0, 4),
    ),
  ];
}

/// Typography scale for Scamora.
abstract final class ScamoraTypography {
  static const TextStyle displayLarge = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.w700,
    height: 1.25,
    letterSpacing: -0.5,
    color: ScamoraColors.white,
  );

  static const TextStyle displayMedium = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w700,
    height: 1.25,
    letterSpacing: -0.3,
    color: ScamoraColors.white,
  );

  static const TextStyle headlineLarge = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    height: 1.3,
    letterSpacing: -0.2,
    color: ScamoraColors.white,
  );

  static const TextStyle headlineMedium = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    height: 1.35,
    color: ScamoraColors.white,
  );

  static const TextStyle titleLarge = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    height: 1.4,
    color: ScamoraColors.white,
  );

  static const TextStyle titleMedium = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: 1.4,
    color: ScamoraColors.white,
  );

  static const TextStyle bodyLarge = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: ScamoraColors.white,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: ScamoraColors.textSecondary,
  );

  static const TextStyle bodySmall = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 1.45,
    color: ScamoraColors.textMuted,
  );

  static const TextStyle labelLarge = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.2,
    letterSpacing: 0.4,
    color: ScamoraColors.white,
  );

  static const TextStyle labelMedium = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 1.2,
    letterSpacing: 0.5,
    color: ScamoraColors.skyBlue,
  );

  static const TextTheme textTheme = TextTheme(
    displayLarge: displayLarge,
    displayMedium: displayMedium,
    headlineLarge: headlineLarge,
    headlineMedium: headlineMedium,
    titleLarge: titleLarge,
    titleMedium: titleMedium,
    bodyLarge: bodyLarge,
    bodyMedium: bodyMedium,
    bodySmall: bodySmall,
    labelLarge: labelLarge,
    labelMedium: labelMedium,
  );
}

/// Complete Material ThemeData for Scamora.
abstract final class ScamoraTheme {
  static ThemeData get darkTheme {
    const colorScheme = ColorScheme.dark(
      primary: ScamoraColors.neonCyan,
      onPrimary: ScamoraColors.midnightBlack,
      secondary: ScamoraColors.emeraldGreen,
      onSecondary: ScamoraColors.midnightBlack,
      tertiary: ScamoraColors.electricBlue,
      onTertiary: ScamoraColors.white,
      surface: ScamoraColors.deepNavy,
      onSurface: ScamoraColors.white,
      error: ScamoraColors.dangerRed,
      onError: ScamoraColors.midnightBlack,
      outline: ScamoraColors.borderSubtle,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: ScamoraColors.midnightBlack,
      textTheme: ScamoraTypography.textTheme,
      appBarTheme: const AppBarTheme(
        backgroundColor: ScamoraColors.midnightBlack,
        foregroundColor: ScamoraColors.white,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: ScamoraTypography.headlineMedium,
      ),
      cardTheme: CardThemeData(
        color: ScamoraColors.deepNavy,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: ScamoraRadius.card,
          side: const BorderSide(color: ScamoraColors.borderSubtle),
        ),
        margin: const EdgeInsets.symmetric(vertical: ScamoraSpacing.sm),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: ScamoraColors.emeraldGreen,
          foregroundColor: ScamoraColors.midnightBlack,
          textStyle: ScamoraTypography.labelLarge,
          padding: const EdgeInsets.symmetric(
            horizontal: ScamoraSpacing.lg,
            vertical: ScamoraSpacing.md,
          ),
          shape: RoundedRectangleBorder(borderRadius: ScamoraRadius.button),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: ScamoraColors.neonCyan,
          side: const BorderSide(color: ScamoraColors.neonCyan),
          textStyle: ScamoraTypography.labelLarge,
          padding: const EdgeInsets.symmetric(
            horizontal: ScamoraSpacing.lg,
            vertical: ScamoraSpacing.md,
          ),
          shape: RoundedRectangleBorder(borderRadius: ScamoraRadius.button),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: ScamoraColors.deepNavy,
        hintStyle: ScamoraTypography.bodyMedium,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: ScamoraSpacing.md,
          vertical: ScamoraSpacing.md,
        ),
        border: OutlineInputBorder(
          borderRadius: ScamoraRadius.input,
          borderSide: const BorderSide(color: ScamoraColors.borderSubtle),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: ScamoraRadius.input,
          borderSide: const BorderSide(color: ScamoraColors.borderSubtle),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: ScamoraRadius.input,
          borderSide: const BorderSide(
            color: ScamoraColors.neonCyan,
            width: 1.5,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: ScamoraRadius.input,
          borderSide: const BorderSide(color: ScamoraColors.dangerRed),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: ScamoraColors.borderSubtle,
        thickness: 1,
      ),
    );
  }
}
