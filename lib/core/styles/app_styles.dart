import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:flutter/material.dart';


class AppStyles {
  static TextStyle heading({
    double fontSize = 38,
    Color color = AppColors.themeTextDark,
    FontWeight fontWeight = FontWeight.bold,
    double height = 1.2,
  }) {
    return TextStyle(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height,
      fontFamily: "PlusJakartaSans",
    );
  }
    static TextStyle heading2({
    double fontSize = 24,
    Color color = AppColors.themeTextDark,
    FontWeight fontWeight = FontWeight.bold,
 
  }) {
    return TextStyle(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
 
      fontFamily: "PlusJakartaSans",
    );
  }
 static TextStyle subHeading({
    double fontSize = 20,
    Color color = AppColors.themeTextDark,
    FontWeight fontWeight = FontWeight.bold,
    double height = 1.2,
  }) {
    return TextStyle(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height,
      fontFamily: "PlusJakartaSans",
    );
  }
   static TextStyle subHeading2({
    double fontSize = 18,
    Color color = AppColors.themeTextDark,
    FontWeight fontWeight = FontWeight.bold,
    double height = 1.2,
  }) {
    return TextStyle(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height,
      fontFamily: "PlusJakartaSans",
    );
  }
  static TextStyle body({
    double fontSize = 18,
    Color color = AppColors.themeTextDark,
    FontWeight fontWeight = FontWeight.normal,
    double? height,
  }) {
    return TextStyle(
      fontSize: fontSize,
      color: color,
      fontWeight: fontWeight,
      height: height,
      fontFamily: "PlusJakartaSans",
    );
  }

  static TextStyle link({
    double fontSize = 14,
    Color color = Colors.blue,
    FontWeight fontWeight = FontWeight.w600,
    TextDecoration decoration = TextDecoration.underline,
  }) {
    return TextStyle(
      fontSize: fontSize,
      color: color,
      fontWeight: fontWeight,
      decoration: decoration,
      fontFamily: "PlusJakartaSans",
    );
  }
  static TextStyle error({
    double fontSize = 14,
    Color color = Colors.red,
    FontWeight fontWeight = FontWeight.w600,
    TextDecoration decoration = TextDecoration.underline,
  }) {
    return TextStyle(
      fontSize: fontSize,
      color: color,
      fontWeight: fontWeight,
      decoration: decoration,
      fontFamily: "PlusJakartaSans",
    );
  }
  static TextStyle body1({
    double fontSize = 16,
    Color color = AppColors.darkGrey,
    FontWeight fontWeight = FontWeight.normal,
    double? height,
  }) {
    return TextStyle(
      fontSize: fontSize,
      color: color,
      fontWeight: fontWeight,
      height: height,
      fontFamily: "PlusJakartaSans",
    );
  }
    static TextStyle body2({
    double fontSize = 14,
    Color color = AppColors.darkGrey,
    FontWeight fontWeight = FontWeight.normal,
    double? height,
  }) {
    return TextStyle(
      fontSize: fontSize,
      color: color,
      fontWeight: fontWeight,
      height: height,
      fontFamily: "PlusJakartaSans",
    );
  }
   static TextStyle body3({
    double fontSize = 12,
    Color color = AppColors.darkGrey,
    FontWeight fontWeight = FontWeight.normal,
    double? height,
  }) {
    return TextStyle(
      fontSize: fontSize,
      color: color,
      fontWeight: fontWeight,
      height: height,
      fontFamily: "PlusJakartaSans",
    );
  }
   static TextStyle body4({
    double fontSize = 10,
    Color color = AppColors.darkGrey,
    FontWeight fontWeight = FontWeight.normal,
    double? height,
  }) {
    return TextStyle(
      fontSize: fontSize,
      color: color,
      fontWeight: fontWeight,
      height: height,
      fontFamily: "PlusJakartaSans",
    );
  }
}
