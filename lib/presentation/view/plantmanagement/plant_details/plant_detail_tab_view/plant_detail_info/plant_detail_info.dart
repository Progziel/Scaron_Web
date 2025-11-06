import 'package:elios_app/core/styles/app_images.dart';
import 'package:elios_app/core/utils/conversion_utils.dart';
import 'package:elios_app/core/utils/date_helpers.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../logic/plant_management/plant_detail/plant_detail_cubit.dart';
import '../../../../../logic/plant_management/plant_detail/plant_detail_state.dart';
import 'components/basic_info_component.dart';
import 'components/plant_info_component.dart';

class PlantDetailInfo extends StatelessWidget {
  const PlantDetailInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PlantDetailCubit, PlantDetailState>(
      builder: (context,state) {
        final cubit = context.read<PlantDetailCubit>();
        final state = cubit.state.plantInfo;
        return SingleChildScrollView(
          child: Column(
            children: [
              PlantInfoComponent(
                plantImage: state?.plantProfile ?? '',
                plantName: state?.name ?? '',
                datalogger: '',
                gridConnectionDate: DateHelpers.formatDateString(state?.gridConnectionDate ?? ''),
                plantType: state?.plantType ?? '',
                capacityPerBlock: state?.capacity?.toStringAsFixed(3) ?? '',
                tariffType: state?.currency ?? '',
                tariffRate: ConversionUtils.formatPower(state?.tariff)
              ),
              BasicInfoComponent(
                longitude: state?.longitude ?? 0.0,
                latitude: state?.latitude ?? 0.0,
                plantAddress: state?.address ??' ',
                region: state?.region ?? '',
                timeZone: state?.timeZone ?? '',
                installerDate: DateHelpers.formatDateString(state?.installationDate ?? ''),
                installerEmail: state?.installer?.email ?? '',
                installerPhone:state?.installer?.phoneNumber ?? '',
                installationImages:state?.plantImage ?? [],
                ownerEmail: state?.customer?.email ?? '',
                mapAssetPath: AppImages.mapimage,
                customerPhone:state?.customer?.phoneNumber ?? '',
              ),
            ],
          ),
        );
      }
    );
  }
}
