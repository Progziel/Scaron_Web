import 'package:flutter/material.dart';

import 'app_color.dart';

ThemeData theme({bool dark = false}) {
  return ThemeData(
    scaffoldBackgroundColor: dark ? AppColors.grey : AppColors.white,
    useMaterial3: true,
    colorScheme: dark ? darkColorScheme : lightColorScheme,
    fontFamily: 'SFPro',
    textTheme: dark ? Typography.whiteCupertino : Typography.blackCupertino,
    visualDensity: VisualDensity.adaptivePlatformDensity,
    // ADD THIS: Explicitly theme the date picker
    datePickerTheme: DatePickerThemeData(
      backgroundColor: dark ? AppColors.grey : Colors.white,
      headerBackgroundColor: dark ? AppColors.primary : AppColors.primary,
      headerForegroundColor: Colors.white,
      dayStyle: const TextStyle(color: Colors.white),
      weekdayStyle: TextStyle(color: Colors.white.withOpacity(0.7)),
      todayBackgroundColor: WidgetStateProperty.all(
        dark
            ? AppColors.primary.withOpacity(0.3)
            : AppColors.primary.withOpacity(0.2),
      ),
      todayForegroundColor: WidgetStateProperty.all(
        dark ? Colors.white : AppColors.primary,
      ),
      dayForegroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return Colors.white;
        }
        return dark ? Colors.white : Colors.black;
      }),
      dayBackgroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.primary;
        }
        return null;
      }),
      yearStyle: const TextStyle(color: Colors.white),
      yearForegroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) return Colors.white;
        return dark ? Colors.white : Colors.black;
      }),
      yearBackgroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) return AppColors.primary;
        return null;
      }),
    ),
  );
}

const lightColorScheme = ColorScheme(
  primary: AppColors.primary,
  secondary: AppColors.green,
  onPrimary: AppColors.black,
  onSecondary: AppColors.greenText,
  surface: AppColors.grey,
  onSurface: AppColors.grey,
  error: AppColors.redText,
  onError: Color.fromARGB(255, 237, 233, 233),
  brightness: Brightness.light,
);

const darkColorScheme = ColorScheme(
  primary: AppColors.primary,
  secondary: AppColors.green,
  onPrimary: AppColors.black,
  onSecondary: AppColors.greenText,
  surface: AppColors.grey,
  onSurface: AppColors.grey,
  error: AppColors.redText,
  onError: Color.fromARGB(255, 237, 233, 233),
  brightness: Brightness.light,
);
