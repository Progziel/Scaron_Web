import 'package:elios_app/core/styles/app_styles.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/utils/date_helpers.dart';
import 'package:elios_app/presentation/logic/plant_management/plant_flow_diagram/plant_flow_cubit.dart';
import 'package:elios_app/presentation/logic/plant_management/plant_flow_diagram/plant_flow_state.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../../../core/styles/app_images.dart';
import '../../../../../../../core/styles/theme/app_color.dart';
import '../../../../../../../core/widgets/elios_container_layout.dart';
import '../../../../../../../core/widgets/elios_png_asset.dart';
import '../../../../../../../core/widgets/spider_view/spider_view.dart';

class EnergyFlowComponent extends StatelessWidget {
  final String plantId;
  const EnergyFlowComponent({super.key, required this.plantId});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return EliosContainerLayout(
        child: Column(
          // crossAxisAlignment: CrossAxisAlignment.center,
          // mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                Text(StringKeys.energyFlowText,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Color(0xff4A4A68),
                    )),
                Spacer(),
                EliosPngAsset(image: AppImages.clock),
              BlocBuilder<PlantFlowCubit, PlantFlowState>(
                builder: (context, state) {
                  String time = '';
                  if (state is PlantFlowLoaded) {
          
                    time = DateHelpers.formatTime(state.rootNode.lastCallTime ??' ');
                  }
                  return Text(
                    time,
                    style: AppStyles.subHeading(color: AppColors.themeTextDark2),
                  );
                },
              ),
            ],
          ),
             
            Divider(),
            SizedBox(
             height: height * 0.65,
              child:     SpiderView(plantId: plantId),
            ),
          ],
        ));
  }
}
