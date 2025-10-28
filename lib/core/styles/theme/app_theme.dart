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
