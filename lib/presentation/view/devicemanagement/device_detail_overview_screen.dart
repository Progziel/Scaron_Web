import 'package:elios_app/core/styles/app_styles.dart';
import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/presentation/view/devicemanagement/device_detail_overview.dart';
import 'package:elios_app/presentation/logic/device_detail/device_detail_cubit.dart';
import 'package:elios_app/presentation/logic/device_detail/device_detail_state.dart';
import 'package:elios_app/presentation/view/remote_settings/remote_settings_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DeviceDetailOverviewScreen extends StatelessWidget {
  final String goodsId;
  final String email;

  const DeviceDetailOverviewScreen({
    super.key,
    required this.goodsId,
    required this.email,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DeviceDetailCubit(goodsId: goodsId, email: email)
        ..getDeviceDetailByGoodsId(),
      child: Builder(
        builder: (context) {
          return Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              backgroundColor: Colors.white,
              elevation: 0,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.black),
                onPressed: () => Navigator.pop(context),
              ),
              actions: [
                BlocBuilder<DeviceDetailCubit, DeviceDetailState>(
                  builder: (context, state) {
                    final deviceType = state.deviceDetail?.deviceType ?? '';
                    // Show remote settings only when we have an email and device is not a BATTERY
                    if (email.isNotEmpty &&
                        deviceType.toUpperCase() != StringKeys.batteryText) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 16.0),
                        child: InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => RemoteSettingsScreen(
                                  serialNumber: goodsId,
                                  memberId: email,
                                ),
                              ),
                            );
                          },
                          child: Container(
                            height: 36,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.wifi_outlined,
                                  size: 18,
                                  color: Colors.white,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  StringKeys.remoteSetting,
                                  style: AppStyles.body2(color: Colors.white),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }
                    return const SizedBox.shrink();
                  },
                ),
              ],
            ),
            body: DeviceDetailOverview(
              goodsId: goodsId,
              email: email,
            ),
          );
        },
      ),
    );
  }
}
