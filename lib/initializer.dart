import 'dart:ui';
import 'package:elios_app/core/translation/app_translation.dart';
import 'package:elios_app/di/app_service_locator.dart' show AppServiceLocator;
import 'package:elios_app/navigation/app_navigation.dart';
import 'package:elios_app/navigation/route_name.dart';
import 'package:elios_app/navigation/route_generator.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localization/flutter_localization.dart';
import 'package:get_it/get_it.dart';
import 'package:get_storage/get_storage.dart';
import 'package:elios_app/network/network_repository.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'core/utils/conversion_utils.dart';
import 'firebase_options.dart';
import 'presentation/logic/auth/auth_cubit.dart';
import 'presentation/logic/activity_log_cubit/activity_cubit.dart';
import 'services/image_service.dart';
import 'services/local_storage_service.dart';
import 'services/notification_service.dart';
import 'services/socket_service.dart';

class Initializer {
  static Future<void> initialize() async {
    // WidgetsFlutterBinding should be called in main() before this
    try {
      await GetStorage.init();
    } catch (e) {
      debugPrint('Error initializing GetStorage: $e');
    }

    try {
      await FlutterLocalization.instance.ensureInitialized();
    } catch (e) {
      debugPrint('Error initializing FlutterLocalization: $e');
    }

    try {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
    } catch (e) {
      debugPrint('Error initializing Firebase: $e');
      // Continue even if Firebase fails
    }

    try {
      AppServiceLocator.initializeAppSl();
    } catch (e) {
      debugPrint('Error initializing AppServiceLocator: $e');
    }

    try {
      localization.init(
          mapLocales: AppTranslations.appLocales, initLanguageCode: 'en');
    } catch (e) {
      debugPrint('Error initializing localization: $e');
    }
  }

  static final sessionKey = ValueNotifier<int>(0);
  static void refreshSession() {
    sessionKey.value++;
  }

  static final blocProviders = [
    BlocProvider<AuthCubit>(
      create: (BuildContext context) => sl<AuthCubit>(),
    ),
    BlocProvider<ActivityLogCubit>(
      create: (BuildContext context) => sl<ActivityLogCubit>(),
    ),
  ];

  static Widget responsiveWrapper(BuildContext context, Widget widget) {
    return ResponsiveBreakpoints.builder(
      child: widget,
      breakpoints: [
        const Breakpoint(start: 0, end: 450, name: MOBILE),
        const Breakpoint(start: 451, end: 800, name: TABLET),
        const Breakpoint(start: 801, end: 1280, name: 'LAPTOP'),
        const Breakpoint(start: 1300, end: 1920, name: DESKTOP),
        const Breakpoint(start: 1921, end: double.infinity, name: '4K'),
      ],
    );
  }

  static void dispose() {
    localStorage.clear();
    AppServiceLocator.dispose();
  }

  static bool _isLoggingOut = false;
  static void logOut() {
    if (_isLoggingOut) return;
    _isLoggingOut = true;

    debugPrint("Global LogOut Triggered");

    // 1. Dispose everything (storage, service locator)
    dispose();

    // 2. Reset global cubit state if it's in the service locator
    if (sl.isRegistered<ActivityLogCubit>()) {
      sl<ActivityLogCubit>().reset();
    }
    if (sl.isRegistered<AuthCubit>()) {
      sl<AuthCubit>().reset();
    }

    // 3. Navigate to login
    AppRouter.router.go('/login');

    // 4. Force UI refresh
    refreshSession();

    // Re-enable after a delay to handle future session expires
    Future.delayed(const Duration(seconds: 3), () {
      _isLoggingOut = false;
    });
  }
}

class MyCustomScrollBehavior extends MaterialScrollBehavior {
  @override
  Set<PointerDeviceKind> get dragDevices => {
        PointerDeviceKind.touch,
        PointerDeviceKind.mouse,
      };
}

final sl = GetIt.instance;
final localStorage = LocalStorageService.instance;
final appImageService = AppImageService();
final networkRepository = NetworkRepository();
final notificationService = NotificationService();
final conversionUtils = ConversionUtils();
final localization = FlutterLocalization.instance;
final isNotALastRoute = ValueNotifier<bool>(false);
late SocketService appSocket;
