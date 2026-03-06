import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:flutter/material.dart';
import 'package:responsive_framework/responsive_framework.dart';

extension ResponsivenessExtension on BuildContext {
  // height and widths
  double get width => MediaQuery.of(this).size.width;
  double get height => MediaQuery.of(this).size.height;

  // device types
  bool get isDesktop =>
      ResponsiveBreakpoints.of(this).isDesktop ||
      ResponsiveBreakpoints.of(this).equals('LAPTOP') ||
      ResponsiveBreakpoints.of(this).equals('4K');
  bool get isTablet => ResponsiveBreakpoints.of(this).isTablet;
  bool get isMobile =>
      ResponsiveBreakpoints.of(this).isMobile ||
      ResponsiveBreakpoints.of(this).equals(MOBILE);
  bool get isPhone =>
      ResponsiveBreakpoints.of(this).isPhone ||
      ResponsiveBreakpoints.of(this).equals(PHONE);

  // largeThans
  bool get isLargerThanMobile =>
      ResponsiveBreakpoints.of(this).largerThan(MOBILE);
  bool get isLargerThanTablet =>
      ResponsiveBreakpoints.of(this).largerThan(TABLET);
  bool get isLargerThanDesktop =>
      ResponsiveBreakpoints.of(this).largerThan(DESKTOP);
  bool get isLargerThanPhone =>
      ResponsiveBreakpoints.of(this).largerThan(PHONE);

  // equals
  bool get isEqualsMobile => ResponsiveBreakpoints.of(this).equals(MOBILE);
  bool get isEqualsTablet => ResponsiveBreakpoints.of(this).equals(TABLET);
  bool get isEqualsDesktop => ResponsiveBreakpoints.of(this).equals(DESKTOP);
  bool get isEqualsPhone => ResponsiveBreakpoints.of(this).equals(PHONE);

  // smallerThans
  bool get isSmallerThanMobile =>
      ResponsiveBreakpoints.of(this).smallerThan(MOBILE);
  bool get isSmallerThanTablet =>
      ResponsiveBreakpoints.of(this).smallerThan(TABLET);
  bool get isSmallerThanDesktop =>
      ResponsiveBreakpoints.of(this).smallerThan(DESKTOP);
  bool get isSmallerThanPhone =>
      ResponsiveBreakpoints.of(this).smallerThan(PHONE);

  // inBetweens
  bool get isBetweenMobileAndTablet =>
      ResponsiveBreakpoints.of(this).between(MOBILE, TABLET);
  bool get isBetweenTabletAndDesktop =>
      ResponsiveBreakpoints.of(this).between(TABLET, DESKTOP);
  bool get isBetweenMobileAndDesktop =>
      ResponsiveBreakpoints.of(this).between(MOBILE, DESKTOP);
}

extension ColorsExtension on BuildContext {
  bool get isDark => AdaptiveTheme.of(this).mode.isDark;
  bool get isLight => AdaptiveTheme.of(this).mode.isLight;
  ColorScheme get colorScheme => Theme.of(this).colorScheme;
  Color get primaryColor => colorScheme.primary;
  Color get onPrimaryColor => colorScheme.onPrimary;
  Color get secondaryColor => colorScheme.secondary;
  Color get onSecondaryColor => colorScheme.onSecondary;
  Color get errorColor => colorScheme.error;
  Color get onErrorColor => colorScheme.onError;
  Color get surfaceColor => colorScheme.surface;
  Color get onSurfaceColor => colorScheme.onSurface;
  Color get secondaryContainerColor => colorScheme.secondaryContainer;
  Color get onSecondaryContainerColor => colorScheme.onSecondaryContainer;
  Color get secondaryContainerColorLight => colorScheme.secondaryContainer;
}

extension StringExtensions on String {
  String get capitalizeFirst =>
      isEmpty ? this : '${this[0].toUpperCase()}${substring(1)}';
  String get capitalizeWords => split(' ')
      .map((w) => w.isEmpty
          ? w
          : '${w[0].toUpperCase()}${w.substring(1).toLowerCase()}')
      .join(' ');
  bool get isNumeric => double.tryParse(this) != null;
  int? get toIntOrNull => int.tryParse(this);
  double? get toDoubleOrNull => double.tryParse(this);
  String get removeSpaces => replaceAll(' ', '');
  String get reversed => split('').reversed.join('');
  String get forWeb => replaceFirst('assets/', '');
}

extension IntExtensions on int {
  bool get isEvenNumber => this % 2 == 0;
  bool get isOddNumber => this % 2 != 0;
  double get asDouble => toDouble();
  Duration get seconds => Duration(seconds: this);
  Duration get milliseconds => Duration(milliseconds: this);
  String get withCommas => toString().replaceAllMapped(
        RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
        (m) => '${m[1]},',
      );
}

extension DoubleExtensions on double {
  double get round2 => double.parse(toStringAsFixed(2));
  double roundTo(int places) => double.parse(toStringAsFixed(places));
  int get asInt => toInt();
  String get withCommas => toStringAsFixed(2).replaceAllMapped(
        RegExp(r'(\d)(?=(\d{3})+\.)'),
        (m) => '${m[1]},',
      );
}

extension NumExtensions on num {
  num clampTo(num min, num max) => this < min ? min : (this > max ? max : this);
  num percentOf(num total) => (this / 100) * total;
  String get asCurrency => '\$${toStringAsFixed(2)}';
}
