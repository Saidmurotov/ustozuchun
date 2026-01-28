import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_text_styles.dart';

/// Application Theme Configuration
class AppTheme {
  // Private constructor to prevent instantiation
  AppTheme._();

  /// Light Theme Data
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: ColorScheme.light(
        primary: AppColors.primary,
        secondary: AppColors.secondary,
        error: AppColors.error,
        surface: AppColors.surface,
        background: AppColors.background,
      ),
      scaffoldBackgroundColor: AppColors.background,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.white,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: AppTextStyles.headlineLarge.copyWith(
          color: AppColors.grey900,
        ),
        iconTheme: const IconThemeData(color: AppColors.grey900),
      ),
      cardTheme: CardThemeData(
        color: AppColors.white,
        elevation: 1,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: AppColors.border, width: 0.5),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          textStyle: AppTextStyles.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          side: const BorderSide(color: AppColors.primary, width: 1.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          textStyle: AppTextStyles.labelLarge,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          textStyle: AppTextStyles.labelLarge,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.grey100,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.error, width: 2),
        ),
        hintStyle: AppTextStyles.bodyMedium.copyWith(
          color: AppColors.grey400,
        ),
        labelStyle: AppTextStyles.bodyMedium.copyWith(
          color: AppColors.grey700,
        ),
        errorStyle: AppTextStyles.labelSmall.copyWith(
          color: AppColors.error,
        ),
      ),
      textTheme: TextTheme(
        displayLarge: AppTextStyles.displayLarge.copyWith(color: AppColors.grey900),
        displayMedium: AppTextStyles.displayMedium.copyWith(color: AppColors.grey900),
        displaySmall: AppTextStyles.displaySmall.copyWith(color: AppColors.grey900),
        headlineLarge: AppTextStyles.headlineLarge.copyWith(color: AppColors.grey900),
        headlineMedium: AppTextStyles.headlineMedium.copyWith(color: AppColors.grey900),
        headlineSmall: AppTextStyles.headlineSmall.copyWith(color: AppColors.grey900),
        titleLarge: AppTextStyles.titleLarge.copyWith(color: AppColors.grey900),
        titleMedium: AppTextStyles.titleMedium.copyWith(color: AppColors.grey700),
        titleSmall: AppTextStyles.titleSmall.copyWith(color: AppColors.grey700),
        bodyLarge: AppTextStyles.bodyLarge.copyWith(color: AppColors.grey900),
        bodyMedium: AppTextStyles.bodyMedium.copyWith(color: AppColors.grey700),
        bodySmall: AppTextStyles.bodySmall.copyWith(color: AppColors.grey600),
        labelLarge: AppTextStyles.labelLarge.copyWith(color: AppColors.primary),
        labelMedium: AppTextStyles.labelMedium.copyWith(color: AppColors.grey700),
        labelSmall: AppTextStyles.labelSmall.copyWith(color: AppColors.grey600),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.border,
        thickness: 0.5,
        space: 16,
      ),
    );
  }
}
