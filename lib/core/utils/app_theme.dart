import 'package:evently_app/core/utils/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class AppTheme {
  static ThemeData light = ThemeData(
    primaryColor: AppColors.lightPrimaryColor,
    primaryColorLight: AppColors.lightPrimaryColor,
    scaffoldBackgroundColor: AppColors.lightBgColor,
    cardColor: AppColors.white,
    colorScheme: ColorScheme.fromSeed(
      brightness: Brightness.light,
      seedColor: AppColors.lightPrimaryColor,
      primary: AppColors.lightPrimaryColor,
      secondary: AppColors.white,
      onPrimary: AppColors.lightBgColor,
      onSurface: AppColors.lightTextColor,
      surface: AppColors.white,
      scrim: AppColors.red,
      shadow: AppColors.grayColor,
      secondaryFixed: AppColors.whiteBorder,
      surfaceTint: AppColors.grayColor,
    ),
    textTheme: TextTheme(
      titleMedium: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: AppColors.lightTextColor,
      ),
      headlineMedium: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w500,
        color: AppColors.white,
      ),
      titleLarge: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: AppColors.lightPrimaryColor,
      ),
      titleSmall: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: AppColors.lightPrimaryColor,
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: AppColors.lightTextColor,
      ),
      labelLarge: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: AppColors.grayColor,
      ),
      labelSmall: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: AppColors.white,
      ),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColors.white,
      selectedItemColor: AppColors.lightPrimaryColor,
      unselectedItemColor: AppColors.grayColor,
    ),
  );
  static ThemeData dark = ThemeData(
    primaryColor: AppColors.darkPrimaryColor,
    primaryColorLight: AppColors.darkTextColor,
    scaffoldBackgroundColor: AppColors.darkBgColor,
    cardColor: AppColors.darkBgColor,
    colorScheme: ColorScheme.fromSeed(
      brightness: Brightness.dark,
      seedColor: AppColors.darkPrimaryColor,
      primary: AppColors.darkPrimaryColor,
      secondary: AppColors.darkBgColor,
      onPrimary: AppColors.darkTextColor,
      onSurface: AppColors.darkTextColor,
      surface: AppColors.white,
      scrim: AppColors.red,
      shadow: AppColors.white,
      secondaryFixed: AppColors.lightPrimaryColor,
      surfaceTint: AppColors.grayColor,
    ),
    textTheme: TextTheme(
      titleMedium: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: AppColors.darkTextColor,
      ),
      headlineMedium: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w500,
        color: AppColors.darkTextColor,
      ),
      titleLarge: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: AppColors.white,
      ),
      titleSmall: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: AppColors.darkTextColor,
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: AppColors.darkTextColor,
      ),
      labelLarge: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: AppColors.darkTextColor,
      ),
      labelSmall: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: AppColors.darkTextColor,
      ),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColors.darkBgColor,
      selectedItemColor: AppColors.darkPrimaryColor,
      unselectedItemColor: AppColors.grayColor,
    ),
  );
}
