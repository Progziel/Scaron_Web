import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:universal_html/html.dart' as html;
import '../initializer.dart';
import '../presentation/logic/home/side_panel/side_panel_cubit.dart';

class AppNavigation {
  static final navigatorKey = GlobalKey<NavigatorState>();
  static BuildContext? get _maybeContext => navigatorKey.currentContext;
  static void buildSidePanel() {
    final ctx = _maybeContext;
    if (ctx == null) return;
    isNotALastRoute.value = Navigator.of(ctx).canPop();
    // Update route index in SidePanelCubit when route changes
    try {
      final context = navigatorKey.currentContext;
      if (context != null) {
        final cubit = context.read<SidePanelCubit>();
        cubit.setRouteIndex();
      }
    } catch (e) {
      // SidePanelCubit might not be available yet, ignore
    }
  }

  static void pushNamed(
    String routeName, {
    dynamic extra,
    Map<String, String>? pathParameters,
    Map<String, String>? queryParameters,
  }) {
    final ctx = _maybeContext;
    if (ctx == null) return;
    ctx.pushNamed(routeName,
        extra: extra,
        pathParameters: pathParameters ?? {},
        queryParameters: queryParameters ?? {});
    buildSidePanel();
  }

  static void goNamed(
    String routeName, {
    dynamic extra,
    Map<String, String>? pathParameters,
    Map<String, String>? queryParameters,
  }) {
    final ctx = _maybeContext;
    if (ctx == null) return;
    ctx.goNamed(routeName,
        extra: extra,
        pathParameters: pathParameters ?? {},
        queryParameters: queryParameters ?? {});
    buildSidePanel();
  }

  static Future<T?> pushNamedWithResult<T>(
    String routeName, {
    dynamic extra,
    Map<String, String>? pathParameters,
    Map<String, String>? queryParameters,
  }) async {
    final ctx = _maybeContext;
    if (ctx == null) return Future.value(null);
    return ctx
        .pushNamed<T>(
      routeName,
      extra: extra,
      pathParameters: pathParameters ?? {},
      queryParameters: queryParameters ?? {},
    )
        .then((val) {
      buildSidePanel();
      return val;
    });
  }

  static void clearStackAndNavigateTo(
    String routeName, {
    dynamic extra,
    Map<String, String>? pathParameters,
  }) {
    // Navigate to the route and clear the stack by resetting to the root
    final ctx = _maybeContext;
    if (ctx == null) return;
    while (Navigator.of(ctx).canPop()) {
      Navigator.of(ctx).pop();
    }
    ctx.goNamed(
      routeName,
      extra: extra,
      pathParameters: pathParameters ?? {},
    );
  }

  static void popUntil(
    String routeName, {
    dynamic extra,
    Map<String, String>? pathParameters,
    Map<String, String>? queryParameters,
  }) {
    final ctx = _maybeContext;
    if (ctx == null) return;
    ctx.goNamed(routeName,
        extra: extra,
        pathParameters: pathParameters ?? {},
        queryParameters: queryParameters ?? {});
    buildSidePanel();
  }

  static void pushReplacementNamed(
    String routeName, {
    dynamic extra,
    Map<String, String>? pathParameters,
    Map<String, String>? queryParameters,
  }) {
    final ctx = _maybeContext;
    if (ctx == null) return;
    ctx.replaceNamed(routeName,
        extra: extra,
        pathParameters: pathParameters ?? {},
        queryParameters: queryParameters ?? {});
    buildSidePanel();
  }

  static void pop<T>([T? result]) {
    final ctx = _maybeContext;
    if (ctx == null) return;
    if (Navigator.of(ctx).canPop()) {
      Navigator.of(ctx).pop(result);
    }
    buildSidePanel();
  }

  static bool canPop() {
    final ctx = _maybeContext;
    if (ctx == null) return false;
    return Navigator.of(ctx).canPop();
  }

  static void safePop({String? fallbackRoute}) {
    final ctx = _maybeContext;
    if (ctx == null) return;
    if (Navigator.of(ctx).canPop()) {
      try {
        Navigator.of(ctx).pop();
        buildSidePanel();
      } catch (e) {
        if (fallbackRoute != null) {
          ctx.goNamed(fallbackRoute);
          buildSidePanel();
        }
      }
    } else {
      if (fallbackRoute != null) {
        ctx.goNamed(fallbackRoute);
        buildSidePanel();
      }
    }
  }

  static String getCurrentPathFromBrowser() {
    final location = html.window.location.href;
    final hashedPath = location.split('#');
    final path = hashedPath.length > 1 ? hashedPath[1] : location;
    return path;
  }

  static int getSidePanelIndexFromRoute() {
    final currentPath = getCurrentPathFromBrowser();

    // Check routes in order of side panel items
    if (currentPath.startsWith('/dashboard')) return 0;

    if (currentPath.startsWith('/users') ||
        currentPath.startsWith('/user-overview') ||
        currentPath.startsWith('/adduserpage') ||
        currentPath.startsWith('/userEditTabView')) return 1;

    if (currentPath.startsWith('/plantManagement') ||
        currentPath.startsWith('/plantDetail') ||
        currentPath.startsWith('/addplant') ||
        currentPath.startsWith('/updatePlant')) return 2;

    if (currentPath.startsWith('/devicemanagement') ||
        currentPath.startsWith('/deviceOverview') ||
        currentPath.startsWith('/adddevice') ||
        currentPath.startsWith('/remotesetting') ||
        currentPath.startsWith('/assigndeviceplant') ||
        currentPath.startsWith('/devicecontentdata') ||
        currentPath.startsWith('/generator-info')) return 3;

    if (currentPath.startsWith('/alerts') ||
        currentPath.startsWith('/alert-detail')) return 4;

    if (currentPath.startsWith('/reportings') ||
        currentPath.startsWith('/exportScreen')) return 5;

    if (currentPath.startsWith('/activity-logs')) return 6;

    if (currentPath.startsWith('/settings') ||
        currentPath.startsWith('/settingsTwoFaScreen') ||
        currentPath.startsWith('/changePassword') ||
        currentPath.startsWith('/editAccountPageWeb') ||
        currentPath.startsWith('/accessPermissionPageWeb') ||
        currentPath.startsWith('/securityPageWeb')) return 7;

    return 0; // Default to dashboard
  }
}
