import 'package:elios_app/core/styles/app_images.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:flutter/cupertino.dart';

import 'components/basic_info_component.dart';
import 'components/plant_info_component.dart';

class PlantDetailInfo extends StatelessWidget {
  const PlantDetailInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          PlantInfoComponent(
            plantName: 'James Anderson',
            datalogger: 'A124228060503ZE6',
            gridConnectionDate: '2025-02-05',
            plantType: 'Residential Plant',
            capacityPerBlock: '580W',
            tariffType: 'Fixed',
            tariffRate: '19 \$/Kwh',
          ),
          BasicInfoComponent(
            longitude: 1131,
            latitude: 21,
            region: "New York",
            timeZone: "America/New_York",
            installerDate: "1999-01-01",
            installerEmail: "email@gmail.com",
            installerPhone: "1293829",
            installationImages: [
              AppImages.plantName,
              AppImages.plantName,
              AppImages.plantName,
              AppImages.plantName,
            ],
            ownerEmail: StringKeys.ownerEmail,
            mapAssetPath: AppImages.mapimage,
            customerPhone:StringKeys.phonenumText,
          ),
        ],
      ),
    );
  }
}
