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
    final userRole = localStorage.getUser()?.role;
    
    return [
         if (userRole != UserRole.endUser)
      SidePanelItem(
        title: 'Dashboard',
        image: AppImages.dashboard,
        routeName: RouteName.dashboard,
      ),
      // ✅ HIDE USER MANAGEMENT TAB WHEN ROLE IS END USER
      if (userRole != UserRole.endUser)
        SidePanelItem(
          title: 'User Management',
          image: AppImages.users,
          routeName: RouteName.users,
        ),
      SidePanelItem(
        title:userRole != UserRole.endUser ? 'Plant Management' : 'Dashboard',
        image: AppImages.plant,
        routeName: RouteName.plantManagement,
      ),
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
