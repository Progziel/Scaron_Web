import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/initializer.dart';
import '../../core/styles/theme/app_theme.dart';
import '../../navigation/route_generator.dart';

class EliosApp extends StatefulWidget {
  const EliosApp({super.key, this.savedTheme});
  final AdaptiveThemeMode? savedTheme;
  @override
  State<EliosApp> createState() => _EliosAppState();
}

class _EliosAppState extends State<EliosApp> {
  @override
  void initState() {
    super.initState();
    localization.onTranslatedLanguage = _onTranslatedLanguage;
  }

  void _onTranslatedLanguage(Locale? locale) {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return AdaptiveTheme(
        light: theme(),
        dark: theme(dark: true),
        initial: widget.savedTheme ?? AdaptiveThemeMode.light,
        builder: (theme, darkTheme) {
          return ValueListenableBuilder<int>(
              valueListenable: Initializer.sessionKey,
              builder: (context, value, child) {
                return MultiBlocProvider(
                  key: ValueKey(value),
                  providers: Initializer.blocProviders,
                  child: MaterialApp.router(
                    scrollBehavior: MyCustomScrollBehavior(),
                    routerConfig: AppRouter.router,
                    theme: theme,
                    darkTheme: darkTheme,
                    title: 'Elios',
                    builder: (context, widget) {
                      return Initializer.responsiveWrapper(context, widget!);
                    },
                    supportedLocales: localization.supportedLocales,
                    localizationsDelegates: localization.localizationsDelegates,
                  ),
                );
              });
        });
  }
}
