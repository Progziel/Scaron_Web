import 'package:elios_app/core/utils/spaces_util.dart';
import 'package:elios_app/core/widgets/app_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/styles/app_styles.dart';
import '../../../../../core/translation/string_keys.dart';
import '../../../../../core/widgets/switch_widget.dart';
import '../../../../../data/models/notification/notification_pref_model.dart';
import '../../../../logic/settings/notification_preferences/notification_pref_cubit.dart';
import '../../../../logic/settings/notification_preferences/notification_pref_state.dart';

class NotificationPreferencesScreen extends StatelessWidget {
  const NotificationPreferencesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NotificationPreferencesCubit()..init(),
      child: BlocBuilder<NotificationPreferencesCubit,
          NotificationPreferencesState>(
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(child: AppIndicator());
          }

          final preferences =
              state.preferences ?? NotificationPreferencesModel();

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SpaceH10(),
                Text(
                  StringKeys.notificationText,
                  style: AppStyles.subHeading(),
                ),
                SpaceH40(),
                getNotificationTile(
                  title: StringKeys.deviceFaultAlerts,
                  value: preferences.allowDeviceAlerts ?? false,
                  onChanged: (value) {
                    final updatedPrefs = NotificationPreferencesModel(
                      allowDeviceAlerts: value,
                      allowFirmwareAlerts: preferences.allowFirmwareAlerts,
                      allowLoginAlerts: preferences.allowLoginAlerts,
                    );
                    context
                        .read<NotificationPreferencesCubit>()
                        .updateNotificationPreferences(updatedPrefs);
                  },
                ),
                SpaceH20(),
                getNotificationTile(
                  title: StringKeys.allowFirmwareAlerts,
                  value: preferences.allowFirmwareAlerts ?? false,
                  onChanged: (value) {
                    final updatedPrefs = NotificationPreferencesModel(
                      allowDeviceAlerts: preferences.allowDeviceAlerts,
                      allowFirmwareAlerts: value,
                      allowLoginAlerts: preferences.allowLoginAlerts,
                    );
                    context
                        .read<NotificationPreferencesCubit>()
                        .updateNotificationPreferences(updatedPrefs);
                  },
                ),
                SpaceH20(),
                getNotificationTile(
                  title: StringKeys.allowLoginAlerts,
                  value: preferences.allowLoginAlerts ?? false,
                  onChanged: (value) {
                    final updatedPrefs = NotificationPreferencesModel(
                      allowDeviceAlerts: preferences.allowDeviceAlerts,
                      allowFirmwareAlerts: preferences.allowFirmwareAlerts,
                      allowLoginAlerts: value,
                    );
                    context
                        .read<NotificationPreferencesCubit>()
                        .updateNotificationPreferences(updatedPrefs);
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget getNotificationTile({
    required String title,
    required bool value,
    required Function(bool) onChanged,
  }) {
    return Row(
      children: [
        Text(title, style: AppStyles.subHeading2()),
        const Spacer(),
        SwitchWidget(
          value: value,
          onChanged: onChanged,
        ),
      ],
    );
  }
}
