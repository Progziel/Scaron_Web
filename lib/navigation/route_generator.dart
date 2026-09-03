import 'package:elios_app/presentation/logic/reporting/reportingcubit.dart';
import 'package:elios_app/presentation/view/dashboard/components/dashboard_activity_screen.dart';
import 'package:elios_app/presentation/view/devicemanagement/device_detail_overview_screen.dart';
import 'package:elios_app/presentation/view/remote_settings/remote_settings_screen.dart';
import 'package:elios_app/presentation/view/devicemanagement/generator_info_screen.dart';
import 'package:elios_app/presentation/view/plantmanagement/plant_details/plant_details_screen.dart';
import 'package:elios_app/presentation/view/devicemanagement/assign_device_plant.dart'
    show AssignDevicePlantPage;
import 'package:elios_app/presentation/view/user_management/edit_other_user/user_edit_tab_view.dart';
import 'package:elios_app/presentation/view/devicemanagement/device_managemenet_data.dart';
import 'package:elios_app/presentation/view/devicemanagement/add_device.dart';
import 'package:elios_app/presentation/view/plantmanagement/add_plant/add_plant_screen.dart';
import 'package:elios_app/presentation/view/user_management/add_user/add_user.dart';
import 'package:elios_app/presentation/view/plantmanagement/plant_managment_screeen.dart';
import 'package:elios_app/presentation/view/plantmanagement/update_plant/update_plant_screen.dart';
import 'package:elios_app/presentation/view/reportings/components/exports_screen.dart';
import 'package:elios_app/presentation/view/settings/components/settings_security/components/change_password.dart';
import 'package:elios_app/presentation/view/settings/components/settings_security/components/settings_two_fa_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:elios_app/initializer.dart';
import 'package:elios_app/navigation/app_navigation.dart';
import 'package:elios_app/presentation/view/auth/forget_password/forget_password.dart';
import 'package:elios_app/presentation/view/auth/new_password/new_password.dart';
import '../presentation/view/alerts/alerts_screen.dart';
import '../presentation/view/alerts/components/alerts_detail/alerts_detail_screen.dart';
import '../presentation/view/app_orchestrator/app_orchestrator.dart';
import '../presentation/view/auth/login/login_view.dart';
import '../presentation/view/auth/delete_account/delete_account_view.dart';
import '../presentation/view/auth/verify_otp/two_fac_otp.dart';
import '../presentation/view/auth/verify_otp/verify_otp.dart';
import '../presentation/view/dashboard/dashboard.dart';
import '../presentation/view/home/home_page.dart';
import '../presentation/view/devicemanagement/device_management_screen.dart';
import '../presentation/view/reportings/reporting_screen.dart';
import '../presentation/view/settings/settings_screen.dart';
import '../presentation/view/activity_logs/activity_logs_screen.dart';
import '../presentation/view/user_management/user_management.dart';
import '../presentation/view/user_management/user_overview/user_overview_screen.dart';
import 'route_name.dart';
import 'transition_route.dart' as troute;
import 'package:elios_app/presentation/logic/edit_user_management/edit_user_cubit.dart';
import '../presentation/view/user_management/edit_other_user/edit_account_page_web.dart';
import '../presentation/view/user_management/edit_other_user/access_permission_page_web.dart';
import '../presentation/view/user_management/edit_other_user/security_page_web.dart';
import '../presentation/logic/upload_images/upload_images_cubit.dart';

class AppRouter {
  static final router = GoRouter(
    navigatorKey: AppNavigation.navigatorKey,
    routes: [
      troute.TransitionRoute.fadeTransitionRoute(
        path: '/',
        redirect: (context, state) {
          // Check if user has valid access token (persistent session)
          final accessToken = localStorage.getBearerToken();
          final user = localStorage.getUser();

          // If user is logged in (has token and user data), go to dashboard
          if (accessToken.isNotEmpty && user != null) {
            return '/dashboard';
          }

          // Otherwise, go to login
          return '/login';
        },
        name: RouteName.appOrchestrator,
        pageBuilder: (context, state) => const AppOrchestrator(),
      ),
      troute.TransitionRoute.fadeTransitionRoute(
        path: '/login',
        shouldRedirect: false,
        name: RouteName.login,
        redirect: (context, state) {
          // If already logged in, redirect to dashboard
          final accessToken = localStorage.getBearerToken();
          final user = localStorage.getUser();

          if (accessToken.isNotEmpty && user != null) {
            return '/dashboard';
          }

          // Not logged in, show login page
          return null;
        },
        pageBuilder: (context, state) => const LoginView(),
        routes: [
          troute.TransitionRoute.fadeTransitionRoute(
            path: '/:email',
            shouldRedirect: false,
            name: RouteName.twoFacOtp,
            pageBuilder: (context, state) {
              final email = state.pathParameters['email']!;
              return TFAOtp(email: email);
            },
          ),
        ],
      ),
      troute.TransitionRoute.fadeTransitionRoute(
        path: '/deleteAccount',
        shouldRedirect: false,
        name: RouteName.deleteAccount,
        pageBuilder: (context, state) => const DeleteAccountView(),
      ),
      troute.TransitionRoute.fadeTransitionRoute(
        path: '/forget-password',
        shouldRedirect: false,
        name: RouteName.forgetPassword,
        redirect: (context, state) {
          // If already logged in, redirect to dashboard
          final accessToken = localStorage.getBearerToken();
          final user = localStorage.getUser();

          if (accessToken.isNotEmpty && user != null) {
            return '/dashboard';
          }

          // Not logged in, show forget password page
          return null;
        },
        pageBuilder: (context, state) => const ForgetPassword(),
        routes: [
          troute.TransitionRoute.fadeTransitionRoute(
            path: '/:email',
            shouldRedirect: false,
            name: RouteName.verifyOtp,
            pageBuilder: (context, state) {
              final email = state.pathParameters['email']!;
              return VerifyOtp(email: email);
            },
          ),
        ],
      ),
      troute.TransitionRoute.fadeTransitionRoute(
        path: '/new-password',
        shouldRedirect: false,
        name: RouteName.newPassword,
        pageBuilder: (context, state) => const NewPassword(),
      ),
      ShellRoute(
        builder: (context, state, child) {
          return HomePage(child: child);
        },
        redirect: (context, state) {
          // Protect all routes inside ShellRoute - require authentication
          final accessToken = localStorage.getBearerToken();
          final user = localStorage.getUser();

          // If not authenticated, redirect to login
          if (accessToken.isEmpty || user == null) {
            return '/login';
          }

          // User is authenticated, allow access
          return null;
        },
        routes: [
          troute.TransitionRoute.fadeTransitionRoute(
            path: '/remotesetting',
            shouldRedirect: false,
            name: RouteName.remotesetting,
            pageBuilder: (context, state) {
              final extra = state.extra;
              final serialNumber = state.uri.queryParameters['serialNumber'] ??
                  (extra is Map ? extra['serialNumber']?.toString() : null) ??
                  '';
              final memberId = state.uri.queryParameters['memberId'] ??
                  (extra is Map ? extra['memberId']?.toString() : null) ??
                  '';
              if (serialNumber.isEmpty || memberId.isEmpty) {
                return Scaffold(
                  body: Center(
                    child: Text(
                        'Missing required parameters: serialNumber and memberId'),
                  ),
                );
              }
              return RemoteSettingsScreen(
                serialNumber: serialNumber,
                memberId: memberId,
              );
            },
          ),
          troute.TransitionRoute.fadeTransitionRoute(
            path: '/dashboard',
            name: RouteName.dashboard,
            pageBuilder: (context, state) {
              return const Dashboard();
            },
          ),
          troute.TransitionRoute.fadeTransitionRoute(
            path: '/exportScreen',
            name: RouteName.exportScreen,
            pageBuilder: (context, state) => ExportsScreen(),
          ),
          troute.TransitionRoute.fadeTransitionRoute(
            path: '/users',
            name: RouteName.users,
            pageBuilder: (context, state) {
              // final userRole = state.extra != null && state.extra is Map
              //     ? (state.extra as Map)["role"] as UserRole
              //     : UserRole.endUser;
              return UserManagement();
            },
          ),
          troute.TransitionRoute.fadeTransitionRoute(
            path: '/user-overview',
            name: RouteName.userOverview,
            pageBuilder: (context, state) {
              final extra = state.extra;
              final userId = state.uri.queryParameters['userId'] ??
                  (extra is String
                      ? extra
                      : (extra is Map ? extra["userId"]?.toString() : '')) ??
                  '';
              final userRole = state.uri.queryParameters['userRole'] ??
                  (extra is String
                      ? extra
                      : (extra is Map ? extra["userRole"]?.toString() : '')) ??
                  '';
              return UserOverviewScreen(
                userId: userId,
                userRole: userRole,
              );
            },
          ),
          troute.TransitionRoute.fadeTransitionRoute(
            path: '/assigndeviceplant',
            name: RouteName.assigndeviceplant,
            pageBuilder: (context, state) => AssignDevicePlantPage(),
          ),
          troute.TransitionRoute.fadeTransitionRoute(
            path: '/devicecontentdata',
            name: RouteName.devicecontentdata,
            pageBuilder: (context, state) => DeviceDcontentPage(),
          ),
          troute.TransitionRoute.fadeTransitionRoute(
            path: '/settingsTwoFaScreen',
            name: RouteName.settingsTwoFaScreen,
            pageBuilder: (context, state) => SettingsTwoFaScreen(),
          ),
          troute.TransitionRoute.fadeTransitionRoute(
            path: '/changePassword',
            name: RouteName.changePassword,
            pageBuilder: (context, state) => ChangePassword(),
          ),
          //  troute.TransitionRoute.fadeTransitionRoute(
          //   path: '/deviceconfiguration',
          //   name: RouteName.deviceconfiguration,
          //   pageBuilder: (context, state) => DeviceConfigurationPage(deviceType: 'battery',deviceSN:"3233223", plant: '2sds',

          //   ),
          // ),
          troute.TransitionRoute.fadeTransitionRoute(
            path: '/alerts',
            name: RouteName.alerts,
            pageBuilder: (context, state) => const AlertsScreen(),
          ),
          troute.TransitionRoute.fadeTransitionRoute(
            path: '/alert-detail',
            name: RouteName.alertDetail,
            pageBuilder: (context, state) => const AlertsDetailScreen(),
          ),
          troute.TransitionRoute.fadeTransitionRoute(
            path: '/addplant',
            name: RouteName.addplant,
            pageBuilder: (context, state) => const AddPlantScreen(),
          ),
          troute.TransitionRoute.fadeTransitionRoute(
            path: '/adddevice',
            name: RouteName.adddevice,
            pageBuilder: (context, state) {
              final plantId = state.uri.queryParameters['plantId'] ?? '';
              return AddDeviceView(plantId: plantId);
            },
          ),
          troute.TransitionRoute.fadeTransitionRoute(
              path: '/plantDetail/:plantId',
              name: RouteName.plantDetail,
              pageBuilder: (context, state) {
                final plantId = state.pathParameters['plantId'] ?? '';

                final extra = state.extra;
                String plantName = state.uri.queryParameters['plantName'] ?? '';
                String autoId = state.uri.queryParameters['autoId'] ?? '';
                String email = state.uri.queryParameters['email'] ?? '';
                String sign = state.uri.queryParameters['sign'] ?? '';

                if (extra is Map) {
                  if (plantName.isEmpty) plantName = extra['plantName']?.toString() ?? '';
                  if (autoId.isEmpty) autoId = extra['autoId']?.toString() ?? '';
                  if (email.isEmpty) email = extra['email']?.toString() ?? '';
                  if (sign.isEmpty) sign = extra['sign']?.toString() ?? '';
                }

                return PlantDetailsScreen(
                  plantId: plantId,
                  plantName: plantName,
                  autoId: autoId,
                  email: email,
                  sign: sign,
                );
              }),
          troute.TransitionRoute.fadeTransitionRoute(
            path: '/adduserpage',
            name: RouteName.adduserpage,
            pageBuilder: (context, state) {
              // Extract fromAddPlant flag from state.extra
              bool fromAddPlant = false;
              if (state.extra is Map) {
                final extraMap = state.extra as Map;
                final value = extraMap['fromAddPlant'];
                if (value != null && value is bool) {
                  fromAddPlant = value;
                }
              }
              return AddUserPage(fromAddPlant: fromAddPlant);
            },
          ),
          troute.TransitionRoute.fadeTransitionRoute(
            path: '/userEditTabView',
            name: RouteName.userEditTabView,
            pageBuilder: (context, state) {
              // Extract userId and userRole from queryParameters or state.extra
              String userId = state.uri.queryParameters['userId'] ?? '';
              String userRole = state.uri.queryParameters['userRole'] ?? '';

              if (userId.isEmpty && userRole.isEmpty && state.extra is Map) {
                final extraMap = state.extra as Map;
                userId = extraMap['userId'] as String? ?? '';
                userRole = extraMap['userRole'] as String? ?? '';
              }

              // Determine tab length based on userRole
              final tabLength = userRole == 'CUSTOMER' ? 2 : 3;

              return DefaultTabController(
                length: tabLength, // Dynamic length based on role
                child: MultiBlocProvider(
                  providers: [
                    BlocProvider(
                      create: (_) => UpdateUserCubit(userId: userId),
                    ),
                    BlocProvider(
                      create: (_) => UploadImageCubit(),
                    ),
                  ],
                  child: UserEditTabView(
                    userId: userId,
                    userRole: userRole,
                  ),
                ),
              );
            },
          ),
          troute.TransitionRoute.fadeTransitionRoute(
            path: '/devicemanagement',
            name: RouteName.devicemanagement,
            pageBuilder: (context, state) => const DevicemanagementScreen(),
          ),
          troute.TransitionRoute.fadeTransitionRoute(
            path: '/deviceOverview',
            name: RouteName.deviceOverview,
            pageBuilder: (context, state) {
              final params = state.extra as Map<String, dynamic>? ?? {};
              // Handle both key formats: 'Goods ID' (from StringKeys.goodsId) and 'goodsId'
              final goodsId = state.uri.queryParameters['goodsId'] ??
                  params['Goods ID']?.toString() ??
                  params['goodsId']?.toString() ??
                  '';
              // Handle both key formats: 'Email' (from StringKeys.email) and 'email'
              final email = state.uri.queryParameters['email'] ??
                  params['Email']?.toString() ??
                  params['email']?.toString() ??
                  '';
              // Extract status from params
              final status = state.uri.queryParameters['status'] ?? params['status']?.toString();

              return DeviceDetailOverviewScreen(
                goodsId: goodsId,
                email: email,
                status: status,
              );
            },
          ),
          troute.TransitionRoute.fadeTransitionRoute(
            path: '/reportings',
            name: RouteName.reporting,
            pageBuilder: (context, state) => BlocProvider(
              create: (_) => ReportingCubit(), // cubit will auto load reports
              child: const ReportingScreen(),
            ),
          ),

          troute.TransitionRoute.fadeTransitionRoute(
              path: '/generator-info',
              name: RouteName.generatorinfo,
              pageBuilder: (context, state) {
                final goodsId = state.extra is String
                    ? state.extra as String
                    : (state.extra is Map
                        ? (state.extra as Map)['goodsId'] as String
                        : '');
                final email = state.extra is String
                    ? state.extra as String
                    : (state.extra is Map
                        ? (state.extra as Map)['email'] as String
                        : '');
                return GeneratorinfoScreen(
                  goodsId: goodsId,
                  email: email,
                );
              }),
          troute.TransitionRoute.fadeTransitionRoute(
            path: '/plantManagement',
            name: RouteName.plantManagement,
            pageBuilder: (context, state) => const PlantmanagmentScreeen(),
            routes: [
              troute.TransitionRoute.fadeTransitionRoute(
                path: '/:id',
                name: RouteName.updatePlant,
                pageBuilder: (context, state) {
                  final plantId = state.pathParameters['id']!;
                  return UpdatePlantScreen(
                    plantId: plantId,
                  );
                },
              ),
            ],
          ),

          troute.TransitionRoute.fadeTransitionRoute(
            path: '/dashboardactivity-logs',
            name: RouteName.dashboardactivityLogs,
            pageBuilder: (context, state) => DashboardActivityScreen(
              showViewBn: true,
            ),
          ),

          troute.TransitionRoute.fadeTransitionRoute(
            path: '/activity-logs',
            name: RouteName.activityLogs,
            pageBuilder: (context, state) => const ActivityLogs(),
          ),
          troute.TransitionRoute.fadeTransitionRoute(
            path: '/settings',
            name: RouteName.settings,
            pageBuilder: (context, state) => const SettingsScreen(),
          ),
          troute.TransitionRoute.fadeTransitionRoute(
            path: '/editAccountPageWeb',
            name: RouteName.editAccountPageWeb,
            pageBuilder: (context, state) {
              final userId = state.extra is String
                  ? state.extra as String
                  : (state.extra is Map
                      ? (state.extra as Map)['userId'] as String
                      : '');
              return EditAccountPageWeb(userId: userId);
            },
          ),
          troute.TransitionRoute.fadeTransitionRoute(
            path: '/accessPermissionPageWeb',
            name: RouteName.accessPermissionPageWeb,
            pageBuilder: (context, state) {
              final userId = state.extra is String
                  ? state.extra as String
                  : (state.extra is Map
                      ? (state.extra as Map)['userId'] as String
                      : '');
              return AccessPermissionPageWeb(userId: userId);
            },
          ),
          troute.TransitionRoute.fadeTransitionRoute(
            path: '/securityPageWeb',
            name: RouteName.securityPageWeb,
            pageBuilder: (context, state) {
              final userId = state.extra is String
                  ? state.extra as String
                  : (state.extra is Map
                      ? (state.extra as Map)['userId'] as String
                      : '');
              return SecurityPageWeb(userId: userId);
            },
          ),
        ],
      ),
    ],
    errorBuilder: (context, state) {
      return const Scaffold(
        body: Center(
          child: Text('Page Not Found'),
        ),
      );
    },
  );
}
