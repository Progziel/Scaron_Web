import 'package:elios_app/presentation/view/settings/components/devicefirmware/devicefrimwareupdate.dart';
import 'package:elios_app/presentation/view/settings/components/notificationpreferences/notificationpreferences.dart';
import 'package:elios_app/presentation/view/settings/components/settings_security/settings_security.dart';
import 'package:flutter/material.dart';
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
        DeviceFirmwareUpgrade(),
      ],
    );
  }
}
