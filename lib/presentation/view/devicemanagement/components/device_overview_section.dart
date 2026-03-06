import 'package:elios_app/core/styles/app_images.dart';
import 'package:elios_app/core/styles/app_styles.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/no_data_widget.dart';
import 'package:elios_app/presentation/view/devicemanagement/components/device_card_widget.dart'
    show DeviceCard;
import 'package:elios_app/presentation/view/devicemanagement/device_management_screen.dart';
import 'package:elios_app/presentation/logic/listing/device_management/device_list_cubit.dart';
import 'package:elios_app/presentation/logic/listing/device_management/device_list_state.dart';
import 'package:elios_app/core/widgets/device_card_shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import '../../../../core/styles/theme/app_color.dart';
import '../../../../core/widgets/elios_common_card.dart';

class DeviceOverviewSection extends StatelessWidget {
  final DeviceType selectedDeviceType;
  final Function(DeviceType) onDeviceSelected;
  const DeviceOverviewSection({
    super.key,
    required this.selectedDeviceType,
    required this.onDeviceSelected,
  });
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeviceListCubit, DeviceListState>(
      builder: (context, state) {
        return EliosCommonCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 4,
                    height: 24,
                    color: Colors.orange,
                  ),
                  const SizedBox(width: 8),
                  Text(StringKeys.deviceOverviewText,
                      style: AppStyles.heading2(color: AppColors.textBlack)),
                ],
              ),
              const Gap(20),
              if (state.isLoadingOverview)
                const DeviceOverviewShimmer()
              else if (state.errorMessage != null)
                Center(
                  child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: NoDataWidget(
                        onTap: () {
                          context.read<DeviceListCubit>().refreshOverview();
                        },
                      )),
                )
              else
                Row(
                  children: [
                    DeviceCard(
                      type: DeviceType.total,
                      title: StringKeys.totalDevicesText,
                      count:
                          state.deviceOverview?.totalDevices.toString() ?? '0',
                      imagePath: AppImages.totalDeviceIcon,
                      color: Colors.orange,
                      selectedDeviceType: selectedDeviceType,
                      onTap: () => onDeviceSelected(DeviceType.total),
                    ),
                    const Gap(16),
                    DeviceCard(
                      type: DeviceType.inverter,
                      title: StringKeys.inverterText,
                      count: state.deviceOverview?.totalInverters.toString() ??
                          '0',
                      imagePath: AppImages.deviceIcon,
                      color: Colors.orange,
                      selectedDeviceType: selectedDeviceType,
                      onTap: () => onDeviceSelected(DeviceType.inverter),
                    ),
                    const Gap(16),
                    DeviceCard(
                      type: DeviceType.battery,
                      title: StringKeys.batteryText,
                      count: state.deviceOverview?.totalBatteries.toString() ??
                          '0',
                      imagePath: AppImages.deviceIcon,
                      color: Colors.orange,
                      selectedDeviceType: selectedDeviceType,
                      onTap: () => onDeviceSelected(DeviceType.battery),
                    ),
                  ],
                ),
            ],
          ),
        );
      },
    );
  }
}
