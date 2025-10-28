
import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/custom_button.dart';
import 'package:elios_app/core/widgets/elios_switch.dart' show EliosSwitch;
import 'package:flutter/material.dart';
import 'package:elios_app/presentation/logic/settings/settings_cubit.dart';
import '../../../../logic/settings/settings_state.dart';

class NotificationData extends StatelessWidget {
  final SettingsState state;
  final SettingsCubit cubit;

  const NotificationData({
    super.key,
    required this.state,
    required this.cubit,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            const Text(
              StringKeys.notificationtext,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Color(0xff4A4A68),
              ),
            ),
            const SizedBox(height: 32),
            SizedBox(
              height: 350,
              child: ListView.builder(
                itemCount: _getNotificationItems().length,
                itemBuilder: (context, index) {
                  final notificationItem = _getNotificationItems()[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          notificationItem['title']!,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: Color(0xffA6A6A6),
                          ),
                        ),
                        Spacer(),
                        EliosSwitch(
                          value:
                              _getNotificationValue(notificationItem['key']!),
                          onChanged: (value) {
                            cubit.updateNotificationPreference(
                              notificationItem['key']!,
                              value,
                            );
                          },
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            CustomButton(
              width: 220,
              title: "Save",
              backgroundColor: AppColors.primary,
              borderRadius: 10,
            ),
          ],
        ),
      ),
    );
  }

  List<Map<String, String>> _getNotificationItems() {
    return [
      {
        'key': 'device_alerts',
        'title': 'Receive device alerts',
        'subtitle': 'Get notified about device status and critical alerts',
      },
      {
        'key': 'firmware_updates',
        'title': 'Receive firmware update notices',
        'subtitle': 'Stay informed about available firmware updates',
      },
      {
        'key': 'login_notifications',
        'title': 'Receive login notifications',
        'subtitle': 'Get alerts when someone logs into your account',
      },
      {
        'key': 'system_notifications',
        'title': 'System notifications',
        'subtitle': 'Receive general system and maintenance notifications',
      },
      {
        'key': 'security_notifications',
        'title': 'Security notifications',
        'subtitle': 'Get alerts about security events and updates',
      },
    ];
  }

  bool _getNotificationValue(String key) {
    // Get the notification preference from state
    // You'll need to add these properties to your SettingsState
    switch (key) {
      case 'device_alerts':
        return state.notificationPreferences?.deviceAlerts ?? true;
      case 'firmware_updates':
        return state.notificationPreferences?.firmwareUpdates ?? true;
      case 'login_notifications':
        return state.notificationPreferences?.loginNotifications ?? true;
      case 'system_notifications':
        return state.notificationPreferences?.systemNotifications ?? true;
      case 'security_notifications':
        return state.notificationPreferences?.securityNotifications ?? true;
      default:
        return false;
    }
  }
}
