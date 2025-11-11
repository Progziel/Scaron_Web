import 'dart:ui' as ui;

import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:flutter/material.dart';

class AppStyles {
  static TextStyle heading({
    double fontSize = 38,
    Color color = AppColors.themeTextDark,
    FontWeight fontWeight = FontWeight.bold,
    double height = 1.2,
    BuildContext? context,
    double? minFontSize,
    double? maxFontSize,
  }) {
    final resolvedFontSize = _responsiveFontSize(
      context: context,
      baseSize: fontSize,
      min: minFontSize,
      max: maxFontSize,
    );
    return TextStyle(
      fontSize: resolvedFontSize,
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
    BuildContext? context,
    double? minFontSize,
    double? maxFontSize,
  }) {
    final resolvedFontSize = _responsiveFontSize(
      context: context,
      baseSize: fontSize,
      min: minFontSize,
      max: maxFontSize,
    );
    return TextStyle(
      fontSize: resolvedFontSize,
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
    BuildContext? context,
    double? minFontSize,
    double? maxFontSize,
  }) {
    final resolvedFontSize = _responsiveFontSize(
      context: context,
      baseSize: fontSize,
      min: minFontSize,
      max: maxFontSize,
    );
    return TextStyle(
      fontSize: resolvedFontSize,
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
    BuildContext? context,
    double? minFontSize,
    double? maxFontSize,
  }) {
    final resolvedFontSize = _responsiveFontSize(
      context: context,
      baseSize: fontSize,
      min: minFontSize,
      max: maxFontSize,
    );
    return TextStyle(
      fontSize: resolvedFontSize,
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
    BuildContext? context,
    double? minFontSize,
    double? maxFontSize,
  }) {
    final resolvedFontSize = _responsiveFontSize(
      context: context,
      baseSize: fontSize,
      min: minFontSize,
      max: maxFontSize,
    );
    return TextStyle(
      fontSize: resolvedFontSize,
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
    BuildContext? context,
    double? minFontSize,
    double? maxFontSize,
  }) {
    final resolvedFontSize = _responsiveFontSize(
      context: context,
      baseSize: fontSize,
      min: minFontSize,
      max: maxFontSize,
    );
    return TextStyle(
      fontSize: resolvedFontSize,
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
    BuildContext? context,
    double? minFontSize,
    double? maxFontSize,
  }) {
    final resolvedFontSize = _responsiveFontSize(
      context: context,
      baseSize: fontSize,
      min: minFontSize,
      max: maxFontSize,
    );
    return TextStyle(
      fontSize: resolvedFontSize,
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
    BuildContext? context,
    double? minFontSize,
    double? maxFontSize,
  }) {
    final resolvedFontSize = _responsiveFontSize(
      context: context,
      baseSize: fontSize,
      min: minFontSize,
      max: maxFontSize,
    );
    return TextStyle(
      fontSize: resolvedFontSize,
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
    BuildContext? context,
    double? minFontSize,
    double? maxFontSize,
  }) {
    final resolvedFontSize = _responsiveFontSize(
      context: context,
      baseSize: fontSize,
      min: minFontSize,
      max: maxFontSize,
    );
    return TextStyle(
      fontSize: resolvedFontSize,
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
    BuildContext? context,
    double? minFontSize,
    double? maxFontSize,
  }) {
    final resolvedFontSize = _responsiveFontSize(
      context: context,
      baseSize: fontSize,
      min: minFontSize,
      max: maxFontSize,
    );
    return TextStyle(
      fontSize: resolvedFontSize,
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
    BuildContext? context,
    double? minFontSize,
    double? maxFontSize,
  }) {
    final resolvedFontSize = _responsiveFontSize(
      context: context,
      baseSize: fontSize,
      min: minFontSize,
      max: maxFontSize,
    );
    return TextStyle(
      fontSize: resolvedFontSize,
      color: color,
      fontWeight: fontWeight,
      height: height,
      fontFamily: "PlusJakartaSans",
    );
  }

  static double _responsiveFontSize({
    BuildContext? context,
    required double baseSize,
    double? min,
    double? max,
  }) {
    final width = context != null ? MediaQuery.sizeOf(context).width : _fallbackScreenWidth ?? 1366;

    double scaleFactor;
    if (width >= 1920) {
      scaleFactor = 1.15;
    } else if (width >= 1600) {
      scaleFactor = 1.08;
    } else if (width >= 1366) {
      scaleFactor = 1.0;
    } else if (width >= 1200) {
      scaleFactor = 0.95;
    } else if (width >= 1024) {
      scaleFactor = 0.9;
    } else if (width >= 768) {
      scaleFactor = 0.88;
    } else {
      scaleFactor = 0.85;
    }

    double size = baseSize * scaleFactor;
    final textScaler = context != null
        ? MediaQuery.textScalerOf(context)
        : TextScaler.linear(_fallbackTextScaleFactor);
    size = textScaler.scale(size);

    if (min != null && size < min) {
      size = min;
    }

    if (max != null && size > max) {
      size = max;
    }

    return size;
  }

  static double? get _fallbackScreenWidth {
    final dispatcher = WidgetsBinding.instance.platformDispatcher;
    final view = dispatcher.views.isNotEmpty ? dispatcher.views.first : null;
    if (view != null) {
      final ratio = view.devicePixelRatio == 0 ? ui.window.devicePixelRatio : view.devicePixelRatio;
      if (ratio != 0) {
        return view.physicalSize.width / ratio;
      }
    }
    return null;
  }

  static double get _fallbackTextScaleFactor {
    return WidgetsBinding.instance.platformDispatcher.textScaleFactor;
  }
}
