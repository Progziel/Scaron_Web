
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/app_indicator.dart';
import 'package:elios_app/core/widgets/no_data_widget.dart';
import 'package:flutter/material.dart';
import 'package:elios_app/core/widgets/spider_view/energymodel.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../../../core/styles/app_images.dart';
import '../../../../../../../core/styles/app_styles.dart';
import '../../../../../../../core/styles/theme/app_color.dart';
import '../../../../../../../core/utils/spaces_util.dart';
import '../../../../../../logic/plant_management/plant_flow_device_detail/plant_device_detail_cubit.dart';
import '../../../../../../logic/plant_management/plant_flow_device_detail/plant_device_detail_state.dart';

class PlantDeviceInfoDialog extends StatelessWidget {
  final EnergyNode node;

  const PlantDeviceInfoDialog({super.key, required this.node});

  @override
  Widget build(BuildContext context) {
    if (node.sn == null) {
      return AlertDialog(
        backgroundColor: Colors.white,
        content: const SizedBox(
          height: 200,
          child: Center(child: Text(StringKeys.noDeviceSerialNumber)),
        ),
      );
    }

    return BlocProvider(
      create: (context) => DeviceFlowDetailCubit()..fetchDeviceDetails(sn: node.sn!),
      child: AlertDialog(
        backgroundColor: Colors.white,
        content: SizedBox(
          height: 500,
          width: 400,
          child: BlocBuilder<DeviceFlowDetailCubit, DeviceFlowDetailState>(
            builder: (context, state) {
              if (state.isLoading) {
                return const Center(child: AppIndicator());
              }
              if (state.details == null) {
                return NoDataWidget(showRefresh: false,); 
                // Column(
                //   mainAxisAlignment: MainAxisAlignment.center,
                //   children: [
                //     Text(state.errorMessage!),
                //     ElevatedButton(
                //       onPressed: () => context.read<DeviceFlowDetailCubit>().fetchDeviceDetails(sn: node.sn!),
                //       child: const Text('Retry'),
                //     ),
                //   ],
                // );
              }
              if (state.details != null) {
                final details = state.details!;
                return SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Align(
                        alignment: Alignment.topRight,
                        child: InkWell(
                          onTap: () => Navigator.of(context).pop(),
                          child: Icon( 
                            Icons.close,
                            color: AppColors.grey,
                          ),
                        ),
                      ),
                      Center(child: Image.asset(AppImages.info)),
                      Center(child: Text('${node.label} Info', style: AppStyles.subHeading())),
                      SpaceH20(),
                      Text('${node.label} Metrics', style: AppStyles.body()),
                      SpaceH20(),
                      _subTitle(title: 'PV', subTitle: details.pv ?? 0),
                      _subTitle(title: 'Grid', subTitle: details.grid ?? 0),
                      _subTitle(title: 'Battery', subTitle: details.battery ?? 0),
                      _subTitle(title: 'Generator', subTitle: details.generator ?? 0),
                      _subTitle(title: 'Load Consumed', subTitle: details.loadConsumed ?? 0),
                    ],
                  ),
                );
              }
              return const SizedBox();
            },
          ),
        ),
      ),
    );
  }

  Widget _subTitle({required String title, required num subTitle}) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: AppStyles.body3(color: AppColors.themeTextDark)),
          Text(
            subTitle.toString() ,
            style: AppStyles.body3(color: AppColors.themeTextDark),
          ),
        ],
      ),
      SpaceH4(),
      Divider(color: AppColors.lightGrey),
      SpaceH8(),
    ],
  );
}