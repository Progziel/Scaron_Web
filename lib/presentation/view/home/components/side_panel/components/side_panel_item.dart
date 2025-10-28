import 'package:elios_app/data/models/user_model/user_model.dart';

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
  static final List<SidePanelItem> sidePanelItems = [
    SidePanelItem(
      title: 'Dashboard',
      image: AppImages.dashboard,
      routeName: RouteName.dashboard,
    ),
    SidePanelItem(
      title: 'User Management',
      image: AppImages.users,
      children: [
        SidePanelItem(
          title: 'All User',
          routeName: RouteName.users,
          arguments: {
            'role': UserRole.admin,
          },
        ),
        SidePanelItem(
          title: 'Sub Admin',
          routeName: RouteName.users,
          arguments: {
            'role': UserRole.subAdmin,
          },
        ),
        SidePanelItem(
          title: 'Distibutor',
          routeName: RouteName.users,
          arguments: {
            'role': UserRole.distributor,
          },
        ),
        SidePanelItem(
          title: 'Installer',
          routeName: RouteName.users,
          arguments: {
            'role': UserRole.installer,
          },
        ),
        SidePanelItem(
          title: 'End User',
          routeName: RouteName.users,
          arguments: {
            'role': UserRole.endUser,
          },
        ),
      ],
    ),
    SidePanelItem(
      title: 'Plant Management',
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
