import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_switch/flutter_switch.dart';
import '../styles/theme/app_color.dart';

class ThemeSwitch extends StatelessWidget {
  const ThemeSwitch({super.key, required this.onToggle});
  final void Function() onToggle;
  @override
  Widget build(BuildContext context) {
    final adaptiveTheme = AdaptiveTheme.of(context);
    return ValueListenableBuilder(
      valueListenable: adaptiveTheme.modeChangeNotifier,
      builder: (context, theme, child) {
        return SizedBox(
          height: 25,
          width: 50,
          child: FlutterSwitch(
            value: adaptiveTheme.mode.isDark,
            toggleColor: AppColors.white,
            activeColor: Color(0xff414141),
            activeSwitchBorder: Border.all(color: AppColors.grey),
            inactiveSwitchBorder: Border.all(color: AppColors.grey),
            inactiveColor: AppColors.transparent,
            activeIcon: const Icon(
              Icons.dark_mode,
              color: Color(0xff414141),
            ),
            inactiveIcon: const Icon(
              Icons.light_mode,
              color: AppColors.primary,
            ),
            onToggle: (value) {
              adaptiveTheme.setThemeMode(
                value ? AdaptiveThemeMode.dark : AdaptiveThemeMode.light,
              );
              onToggle();
            },
          ),
        );
      },
    );
  }
}
