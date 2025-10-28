

import 'package:elios_app/data/repositories/activity_log/activity_log_repo.dart';
import 'package:elios_app/data/repositories/plant_repository.dart/plant_repository.dart';

import '../data/repositories/auth_repository/auth_repository.dart';
import '../initializer.dart';
import '../presentation/logic/activity_log_cubit/activity_cubit.dart';
import '../presentation/logic/alerts/dashboard_alert_cubit.dart';

class AppServiceLocator {
  static void initializeAppSl() {

    // sl.registerLazySingleton<BottomBarCubit>(() => BottomBarCubit());
    // sl.registerLazySingleton<PlantListCubit>(()=> PlantListCubit());

    sl.registerSingleton<ActivityLogRepository>(ActivityLogRepository());
    sl.registerSingleton<AuthRepository>(AuthRepository());
    sl.registerSingleton<PlantRepository>(PlantRepository());
    sl.registerLazySingleton<ActivityLogCubit>(() => ActivityLogCubit());
    sl.registerLazySingleton<DashboardAlertCubit>(() => DashboardAlertCubit());
    //  sl.registerSingleton<ActivityLogRepository>(ActivityLogRepository());
    //  sl.registerSingleton<UserRepository>(UserRepository());/
    //  sl.registerSingleton<OtherUserRepository>(/OtherUserRepository());///////
    // sl.registerLazySingleton<DeviceListCubit>(()=>  DeviceListCubit());
    // sl.registerSingleton<ImagePickRepository>(ImagePickRepository());

    // sl.registerSingleton<DeviceRepository>(DeviceRepository());
    // sl.registerSingleton<DeviceThirdRepository>(DeviceThirdRepository());

    
    // sl.registerSingleton<UploadImageCubit>(
    // UploadImageCubit(imagePickRepository: sl<ImagePickRepository>()),
  // );
  
 
  }

  static Future<void> dispose() async {
    // await sl.reset(dispose: true);
    // initializeAppSl();
  }
}
