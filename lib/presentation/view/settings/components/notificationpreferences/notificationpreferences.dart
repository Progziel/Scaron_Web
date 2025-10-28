import 'package:elios_app/presentation/view/settings/components/notificationpreferences/notificationdata.dart'
    show NotificationData;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/presentation/logic/settings/settings_cubit.dart';
import '../../../../logic/settings/settings_state.dart';

class NotificationPreferencesScreen extends StatelessWidget {
  const NotificationPreferencesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsCubit, SettingsState>(
      builder: (context, state) {
        final cubit = context.read<SettingsCubit>();
        return NotificationData(state: state, cubit: cubit);
      },
    );
  }
}

class NotificationPreferences {
  final bool deviceAlerts;
  final bool firmwareUpdates;
  final bool loginNotifications;
  final bool systemNotifications;
  final bool securityNotifications;

  NotificationPreferences({
    this.deviceAlerts = true,
    this.firmwareUpdates = true,
    this.loginNotifications = true,
    this.systemNotifications = true,
    this.securityNotifications = true,
  });

  NotificationPreferences copyWith({
    bool? deviceAlerts,
    bool? firmwareUpdates,
    bool? loginNotifications,
    bool? systemNotifications,
    bool? securityNotifications,
  }) {
    return NotificationPreferences(
      deviceAlerts: deviceAlerts ?? this.deviceAlerts,
      firmwareUpdates: firmwareUpdates ?? this.firmwareUpdates,
      loginNotifications: loginNotifications ?? this.loginNotifications,
      systemNotifications: systemNotifications ?? this.systemNotifications,
      securityNotifications:
          securityNotifications ?? this.securityNotifications,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'device_alerts': deviceAlerts,
      'firmware_updates': firmwareUpdates,
      'login_notifications': loginNotifications,
      'system_notifications': systemNotifications,
      'security_notifications': securityNotifications,
    };
  }

  factory NotificationPreferences.fromJson(Map<String, dynamic> json) {
    return NotificationPreferences(
      deviceAlerts: json['device_alerts'] ?? true,
      firmwareUpdates: json['firmware_updates'] ?? true,
      loginNotifications: json['login_notifications'] ?? true,
      systemNotifications: json['system_notifications'] ?? true,
      securityNotifications: json['security_notifications'] ?? true,
    );
  }
}
