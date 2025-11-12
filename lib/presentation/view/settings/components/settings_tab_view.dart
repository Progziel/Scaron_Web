import 'package:elios_app/presentation/view/settings/components/device_firm_ware/device_frim_ware_update.dart';
import 'package:elios_app/presentation/view/settings/components/notification_preferences/notification_preferences.dart';
import 'package:elios_app/presentation/view/settings/components/settings_security/settings_security.dart';
import 'package:flutter/material.dart';
import '../../../../data/models/user_model/user_model.dart';
import '../../../../initializer.dart';
import 'profile_settings/profile_settings.dart';

class SettingsTabView extends StatelessWidget {
  const SettingsTabView({super.key, required this.tabController});
  final TabController tabController;

  @override
  Widget build(BuildContext context) {
    return TabBarView(
      controller: tabController,
      children: [
        ProfileSettings(),
        SettingsSecurity(),

        NotificationPreferencesScreen(),
                    if (localStorage.getUser()?.role == UserRole.admin)
        DeviceFirmwareUpgrade(),
      ],
    );
  }
}
