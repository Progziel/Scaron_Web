import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:elios_app/core/utils/extension.dart';
import 'package:responsive_framework/responsive_framework.dart';

class TransitionRoute {
  static GoRoute fadeTransitionRoute({
    required String path,
    required String? name,
    required Widget Function(BuildContext, GoRouterState) pageBuilder,
    bool shouldRedirect = true,
    String Function(BuildContext, GoRouterState)? redirect,
    List<RouteBase> routes = const <RouteBase>[],
  }) {
    return GoRoute(
      path: path,
      name: name,
      pageBuilder: (context, state) => CustomTransitionPage<void>(
        key: state.pageKey,
        transitionDuration: const Duration(milliseconds: 150),
        child: MaxWidthBox(
          maxWidth: 1920,
          child: ResponsiveScaledBox(
            width: ResponsiveValue<double>(context, conditionalValues: [
              Condition.equals(name: MOBILE, value: context.width),
              Condition.between(start: 0, end: 450, value: context.width),
              Condition.between(start: 451, end: 800, value: context.width),
              Condition.between(start: 801, end: 1920, value: context.width),
            ]).value,
            child: pageBuilder(context, state),
          ),
        ),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            
              opacity: CurveTween(curve: Curves.easeIn).animate(animation),
              child: child);
        },
      ),
      routes: routes,
      // redirect: redirect ??
      //     (shouldRedirect
      //         ? (context, state) {
      //             final token = localStorage.getString("token");
      //             if (token != null && token.isNotEmpty) return null;
      //             return '/login';
      //           }
      //         : null),
    );
  }
}
