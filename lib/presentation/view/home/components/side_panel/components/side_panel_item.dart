import 'package:elios_app/data/models/user_model/user_model.dart';
import 'package:elios_app/initializer.dart';

import '../../../../../../core/styles/app_images.dart';
import '../../../../../../navigation/route_name.dart';

class SidePanelItem {
  final String title;
  final String? image;
  final String? routeName;
  final List<SidePanelItem> children;
  Map<String, dynamic>? arguments;

  SidePanelItem({
    required this.title,
    this.image,
    this.arguments,
    this.routeName,
    List<SidePanelItem>? children,
  }) : children = children ?? [];
}

class SidePanelItemList {
  // ✅ CONVERT TO GETTER SO IT EVALUATES DYNAMICALLY BASED ON CURRENT USER ROLE
  static List<SidePanelItem> get sidePanelItems {
    final user = localStorage.getUser();
    final userRole = user?.role;
    final allowUserCreation = user?.allowUserCreation ?? false;
    final allowPlantCreation = user?.allowPlantCreation ?? false;
    final allowDeviceCreation = user?.allowDeviceCreation ?? false;

    return [
      if (userRole != UserRole.endUser)
        SidePanelItem(
          title: 'Dashboard',
          image: AppImages.dashboard,
          routeName: RouteName.dashboard,
        ),
      // ✅ HIDE USER MANAGEMENT TAB WHEN ROLE IS END USER OR allowUserCreation IS FALSE
      if (userRole != UserRole.endUser && allowUserCreation)
        SidePanelItem(
          title: 'User Management',
          image: AppImages.users,
          routeName: RouteName.users,
        ),
      // ✅ HIDE PLANT MANAGEMENT TAB WHEN allowPlantCreation IS FALSE
      if (allowPlantCreation)
        SidePanelItem(
          title: 'Plant Management',
          image: AppImages.plant,
          routeName: RouteName.plantManagement,
        ),
      // ✅ HIDE DEVICE MANAGEMENT TAB WHEN allowDeviceCreation IS FALSE
      if (allowDeviceCreation)
        SidePanelItem(
          title: 'Device Management',
          image: AppImages.device,
          routeName: RouteName.devicemanagement,
        ),
      SidePanelItem(
        title: 'Alerts',
        image: AppImages.bell,
        routeName: RouteName.alerts,
      ),
      SidePanelItem(
        title: 'Reporting',
        image: AppImages.reporting,
        routeName: RouteName.reporting,
      ),
      if (userRole != UserRole.endUser)
        SidePanelItem(
          title: 'Activity Logs',
          image: AppImages.logs,
          routeName: RouteName.activityLogs,
        ),
      SidePanelItem(
        title: 'Settings',
        image: AppImages.settings,
        routeName: RouteName.settings,
      ),
    ];
  }
}
