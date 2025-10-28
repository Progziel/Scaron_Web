import 'package:flutter/material.dart';
import 'package:elios_app/core/utils/extension.dart';

class EliosResponsiveness extends StatelessWidget {
  const EliosResponsiveness({
    super.key,
    required this.mobile,
    required this.desktop,
    this.tablet,
    this.fallback,
  });

  final Widget mobile;
  final Widget desktop;
  final Widget? tablet;
  final Widget? fallback;

  @override
  Widget build(BuildContext context) {
    if (context.isMobile) {
      return mobile;
    } else if (context.isTablet) {
      return tablet ?? fallback ?? mobile;
    } else if (context.isDesktop) {
      return desktop;
    } else {
      return fallback ?? mobile;
    }
  }
}
