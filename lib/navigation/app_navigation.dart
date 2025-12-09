import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:universal_html/html.dart' as html;
import '../initializer.dart';
import '../presentation/logic/home/side_panel/side_panel_cubit.dart';

class AppNavigation {
  static final navigatorKey = GlobalKey<NavigatorState>();
  static final _appContext = navigatorKey.currentState!.context;
  static void buildSidePanel() {
    isNotALastRoute.value = _appContext.canPop();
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
    _appContext.pushNamed(routeName,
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
    return _appContext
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
    while (_appContext.canPop()) {
      _appContext.pop();
    }
    _appContext.goNamed(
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
    _appContext.goNamed(routeName,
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
    _appContext.replaceNamed(routeName,
        extra: extra,
        pathParameters: pathParameters ?? {},
        queryParameters: queryParameters ?? {});
    buildSidePanel();
  }

  static void pop<T>([T? result]) {
    _appContext.pop(result);
    buildSidePanel();
  }

  static bool canPop() {
    return _appContext.canPop();
  }

  static void safePop({String? fallbackRoute}) {
    if (_appContext.canPop()) {
      try {
        _appContext.pop();
        buildSidePanel();
      } catch (e) {
        // If pop fails, navigate to fallback route
        if (fallbackRoute != null) {
          _appContext.goNamed(fallbackRoute);
          buildSidePanel();
        }
      }
    } else {
      // If we can't pop, navigate to fallback route
      if (fallbackRoute != null) {
        _appContext.goNamed(fallbackRoute);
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
    if (currentPath.startsWith('/users')) return 1;
    if (currentPath.startsWith('/plantManagement') || 
        currentPath.startsWith('/plantDetail') || 
        currentPath.startsWith('/addplant') || 
        currentPath.startsWith('/updatePlant')) return 2;
    if (currentPath.startsWith('/devicemanagement') || 
        currentPath.startsWith('/deviceOverview') || 
        currentPath.startsWith('/adddevice') || 
        currentPath.startsWith('/generator-info')) return 3;
    if (currentPath.startsWith('/alerts')) return 4;
    if (currentPath.startsWith('/reportings')) return 5;
    if (currentPath.startsWith('/activity-logs')) return 6;
    if (currentPath.startsWith('/settings')) return 7;
    
    return 0; // Default to dashboard
  }
}
