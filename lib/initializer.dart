import 'dart:ui';
import 'package:elios_app/core/translation/app_translation.dart';
import 'package:elios_app/di/app_service_locator.dart' show AppServiceLocator;
import 'package:elios_app/navigation/app_navigation.dart';
import 'package:elios_app/navigation/route_name.dart';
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
    await GetStorage.init();
    WidgetsFlutterBinding.ensureInitialized();
    await FlutterLocalization.instance.ensureInitialized();
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    AppServiceLocator.initializeAppSl();
    localization.init(
        mapLocales: AppTranslations.appLocales, initLanguageCode: 'en');
  }

  static final blocProviders = [
    BlocProvider<AuthCubit>(
      create: (BuildContext context) => AuthCubit(),
    ),
    BlocProvider<ActivityLogCubit>(
      create: (BuildContext context) => ActivityLogCubit(),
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

  static void logOut() {
    dispose();
    AppNavigation.popUntil(RouteName.login);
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
