import 'package:elios_app/core/styles/app_styles.dart';
import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/utils/conversion_utils.dart';
import 'package:elios_app/presentation/logic/plant_management/plant_detail/plant_detail_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../../../core/styles/app_images.dart';
import '../../../../../../../core/widgets/elios_container_layout.dart';
import '../../../../../../../core/widgets/elios_png_asset.dart';
import '../../../../../../logic/plant_management/plant_detail/plant_detail_state.dart';

class YieldPowerComponent extends StatelessWidget {
  
  const YieldPowerComponent({super.key, });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PlantDetailCubit , PlantDetailState>(
      builder: (context,state) {
        final state = context.read<PlantDetailCubit>().state;
        return Column(
          children: [
            SizedBox(
              width: 300,
              child: EliosContainerLayout(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6,),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                           StringKeys.totalYieldText,
                            style: AppStyles.body1()
                          ),
                          const SizedBox(height: 6),
                          Text(
                            ConversionUtils.formatPower(state.plantOverView?.todayGeneration ?? 0) ,
                            style: AppStyles.body1(color: AppColors.textPrimary)
                          ),
                        ],
                      ),
                      EliosPngAsset(image: AppImages.yield),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 5),
            SizedBox(
               width: 300,
              child: EliosContainerLayout(
                
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6,),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            StringKeys.totalPowertext,
                            style: AppStyles.body1()
                          ),
                          const SizedBox(height: 6),
                          Text(
                                 ConversionUtils.formatPower(state.plantOverView?.kwp ?? 0),
                            style: AppStyles.body1(color: AppColors.textPrimary)
                          ),
                        ],
                      ),
                      EliosPngAsset(image: AppImages.power),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      }
    );
  }
}
