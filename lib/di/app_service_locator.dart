import 'package:elios_app/data/repositories/activity_log/activity_log_repo.dart';
import 'package:elios_app/data/repositories/activity_analytics/activity_analytics_repo.dart';
import 'package:elios_app/data/repositories/states_activity/states_activity_repo.dart';
import 'package:elios_app/data/repositories/plant_repository.dart/plant_repository.dart';
import 'package:elios_app/data/repositories/reporting_repository/reporting_repository.dart';

import '../data/repositories/auth_repository/auth_repository.dart';
import '../data/repositories/image_repository/image_repo.dart';
import '../data/repositories/notification_repository/notification_repository.dart';
import '../data/repositories/third_party_repository/device_repository/device_third_repo.dart';
import '../data/repositories/user_repository/session_repository.dart';
import '../data/repositories/user_repository/user_repository.dart';
import '../initializer.dart';
import '../presentation/logic/activity_log_cubit/activity_cubit.dart';
import '../presentation/logic/activity_analytics/activity_analytics_cubit.dart';
import '../presentation/logic/reporting/device_repository.dart/device_generator_repo.dart';
import '../presentation/logic/reporting/device_repository.dart/device_repo.dart';
import '../presentation/logic/states_activity/states_activity_cubit.dart';
import '../presentation/logic/alerts/dashboard_alert_cubit.dart';
import '../data/repositories/user_repository/other_user_repository.dart';
import '../presentation/logic/auth/auth_cubit.dart';

class AppServiceLocator {
  static void initializeAppSl() {
    sl.registerSingleton<ActivityLogRepository>(ActivityLogRepository());
    sl.registerSingleton<ActivityAnalyticsRepository>(
        ActivityAnalyticsRepository());
    sl.registerSingleton<StatesActivityRepository>(StatesActivityRepository());
    sl.registerSingleton<AuthRepository>(AuthRepository());
    sl.registerSingleton<PlantRepository>(PlantRepository());
    sl.registerLazySingleton<ActivityLogCubit>(() => ActivityLogCubit());
    sl.registerLazySingleton<ActivityAnalyticsCubit>(
        () => ActivityAnalyticsCubit());
    sl.registerLazySingleton<StatesActivityCubit>(() => StatesActivityCubit());
    sl.registerLazySingleton<DashboardAlertCubit>(() => DashboardAlertCubit());
    sl.registerSingleton<UserRepository>(UserRepository());
    sl.registerSingleton<SessionRepository>(SessionRepository());
    sl.registerSingleton<NotificationRepository>(NotificationRepository());
    sl.registerSingleton<ImagePickRepository>(ImagePickRepository());
    sl.registerSingleton<OtherUserRepository>(OtherUserRepository());
    sl.registerSingleton<ReportingRepository>(ReportingRepository());
    sl.registerSingleton<DeviceRepository>(DeviceRepository());
    sl.registerSingleton<DeviceGeneratorRepository>(
        DeviceGeneratorRepository());
    sl.registerSingleton<DeviceThirdRepository>(DeviceThirdRepository());
    sl.registerLazySingleton<AuthCubit>(() => AuthCubit());
  }

  static Future<void> dispose() async {
    await sl.reset(dispose: true);
    initializeAppSl();
  }
}
