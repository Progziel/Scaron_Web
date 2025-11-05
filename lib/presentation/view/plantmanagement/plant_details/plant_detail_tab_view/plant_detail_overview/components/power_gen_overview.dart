import 'package:elios_app/core/styles/app_styles.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/utils/conversion_utils.dart';
import 'package:elios_app/presentation/logic/plant_management/plant_detail/plant_detail_cubit.dart';
import 'package:elios_app/presentation/logic/plant_management/plant_detail/plant_detail_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import '../../../../../../../core/styles/app_images.dart';
import '../../../../../../../core/styles/theme/app_color.dart';
import '../../../../../../../core/widgets/elios_container_layout.dart';
import '../../../../../../../core/widgets/elios_png_asset.dart';

class PowerGenOverview extends StatelessWidget {
  const PowerGenOverview({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 3,
      child: BlocBuilder<PlantDetailCubit, PlantDetailState>(
        builder: (context,state) {
          final cubit = context.read<PlantDetailCubit>();
          return EliosContainerLayout(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  /// LEFT SECTION - Power Generation
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          StringKeys.powerGeneration, 
                          style: const TextStyle(
                            color: Color(0xff4A4A68),
                            fontSize: 22,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const Gap(10),
                        Row(
                          children: const [
                            Icon(Icons.circle, color: Colors.red, size: 8),
                            SizedBox(width: 4),
                            Text(
                              StringKeys.high, 
                              style: TextStyle(
                                color: Color(0xff4A4A68),
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(width: 12),
                            Icon(Icons.circle, color: Colors.green, size: 8),
                            SizedBox(width: 4),
                            Text(
                              StringKeys.moderate, 
                              style: TextStyle(
                                color: Color(0xff4A4A68),
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(width: 12),
                            Icon(Icons.circle, color: Colors.orange, size: 8),
                            SizedBox(width: 4),
                            Text(
                              StringKeys.low, 
                              style: TextStyle(
                                color: Color(0xff4A4A68),
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        const Gap(20),
                        Text(
                          ConversionUtils.formatPower(cubit.state.plantOverView?.powerGeneration ?? 0) ,
                          style: AppStyles.subHeading(color: AppColors.textPrimary) 
                          
                        ),
                      ],
                    ),
                  ),
          
                  EliosPngAsset(
                    image: AppImages.powerGen,
                    width: 100,
                    height: 100,
                  ),
          
                  /// DIVIDER
                  Container(
                    width: 1,
                    height: 100,
                    margin: const EdgeInsets.symmetric(horizontal: 24),
                    color: Colors.grey.shade300,
                  ),
          
                  /// RIGHT SECTION - Revenue
                  Expanded(
                    child: Row(
                      children: [
                        /// Left part of revenue
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                StringKeys.revenue, 
                                style: const TextStyle(
                                  color: Color(0xff4A4A68),
                                  fontSize: 22,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const Gap(10),
                              Row(
                                children: [
                                  EliosPngAsset(
                                    image: AppImages.energy,
                                    width: 18,
                                    height: 18,
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    StringKeys.daysThirty, 
                                    style: const TextStyle(color: Colors.grey),
                                  ),
                                ],
                              ),
                              const Gap(16),
                              // EliosPngAsset(
                              //   image: AppImages.dollarDash,
                              // ),
                             Text(
                          '${cubit.state.plantOverView?.unit ?? '\$'} ${cubit.state.plantOverView?.revenue ?? 0.0}' ,
                          style: AppStyles.subHeading(color: AppColors.textPrimary) 
                          
                        ),
                            ],
                          ),
                        ),
          
                        EliosPngAsset(
                          image: AppImages.revenueHand,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        }
      ),
    );
  }
}