import 'package:material_ui/material_ui.dart';

abstract final class AppColors {
  static const Color forestGreen = Color(0xFF2F6B4F);
  static const Color leafGreen = Color(0xFF5A9A6A);
  static const Color sageMint = Color(0xFFE7F2E8);
  static const Color warmCream = Color(0xFFFBF9F4);
  static const Color pureWhite = Color(0xFFFFFFFF);
  static const Color earthBark = Color(0xFF243126);
  static const Color mutedMoss = Color(0xFF66756A);
  static const Color softStone = Color(0xFFDCE5D9);
  static const Color warmAmber = Color(0xFFE0A63A);

  // Food group colors
  static const Color vegetable = Color(0xFF4C9A5A);
  static const Color vegetableLight = Color(0xFFDCEFE0);
  static const Color protein = Color(0xFFD98B5A);
  static const Color proteinLight = Color(0xFFF6E6DB);
  static const Color grain = Color(0xFFE3C46A);
  static const Color grainLight = Color(0xFFF8F1D8);
  static const Color plateRim = Color(0xFFF1F4EF);
}

abstract final class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
}

abstract final class AppRadii {
  static const double sm = 10;
  static const double md = 16;
  static const double lg = 24;
  static const double pill = 999;
}

abstract final class AppTheme {
  static ThemeData get lightTheme {
    const colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.forestGreen,
      onPrimary: AppColors.pureWhite,
      primaryContainer: AppColors.sageMint,
      onPrimaryContainer: AppColors.earthBark,
      secondary: AppColors.leafGreen,
      onSecondary: AppColors.pureWhite,
      secondaryContainer: AppColors.sageMint,
      onSecondaryContainer: AppColors.earthBark,
      tertiary: AppColors.warmAmber,
      onTertiary: AppColors.pureWhite,
      error: Color(0xFFB84A39),
      onError: AppColors.pureWhite,
      surface: AppColors.pureWhite,
      onSurface: AppColors.earthBark,
      onSurfaceVariant: AppColors.mutedMoss,
      outline: AppColors.softStone,
      outlineVariant: Color(0xFFE8EEE6),
      surfaceContainerLowest: AppColors.pureWhite,
      surfaceContainerLow: AppColors.warmCream,
      surfaceContainer: Color(0xFFF3F6F1),
      surfaceContainerHigh: Color(0xFFEDF2EA),
      surfaceContainerHighest: AppColors.sageMint,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.warmCream,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.warmCream,
        foregroundColor: AppColors.earthBark,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        centerTitle: false,
        titleTextStyle: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.2,
          color: AppColors.earthBark,
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.pureWhite,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.md),
          side: const BorderSide(color: AppColors.softStone),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.pureWhite,
        selectedColor: AppColors.sageMint,
        side: const BorderSide(color: AppColors.softStone),
        labelStyle: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w500,
          color: AppColors.earthBark,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.pill),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.pureWhite,
        indicatorColor: AppColors.sageMint,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected ? AppColors.forestGreen : AppColors.mutedMoss,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: selected ? AppColors.forestGreen : AppColors.mutedMoss,
            size: 24,
          );
        }),
      ),
    );
  }
}
