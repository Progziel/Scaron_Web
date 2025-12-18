import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/utils/conversion_utils.dart';
import 'package:elios_app/core/utils/extension.dart';
import 'package:elios_app/core/widgets/value_box.dart';
import 'package:elios_app/presentation/logic/plant_management/plant_analystics/plant_analytics_cubit.dart';
import 'package:elios_app/presentation/logic/plant_management/plant_cubit.dart';
import 'package:elios_app/presentation/view/plantmanagement/enance_plant_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/core/widgets/elios_responsiveness.dart';
import 'package:gap/gap.dart';
import 'package:elios_app/core/styles/app_images.dart';
import 'package:elios_app/core/widgets/shimmer/table_shimmer.dart';
import '../../logic/plant_management/plant_analystics/plant_analytics_state.dart';

class PlantmanagmentScreeen extends StatelessWidget {
  const PlantmanagmentScreeen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create:(context) => PlantListCubit(), ),
        BlocProvider(create:(context) => PlantAnalyticsCubit(), )
      ],
    
      child: BlocBuilder<PlantAnalyticsCubit, PlantAnalyticsState>(
          builder: (context, state) {
            final cubit = context.read<PlantAnalyticsCubit>();
            return EliosResponsiveness(
              mobile: SingleChildScrollView(
                child: Column(
                  spacing: 10,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildValueBoxOrShimmer(
                          isLoading: state.isLoadingAnalytics,
                          image: AppImages.currentPower,
                          title: StringKeys.currentPowerText,
                          value:  ConversionUtils.formatPower(cubit.state.analyticsCount?.currentPower),
                        ),
                   _buildValueBoxOrShimmer(
                          isLoading: state.isLoadingAnalytics,
                          image: AppImages.todayYield,
                          title: StringKeys.todayYield,
                          value:  ConversionUtils.formatPower(cubit.state.analyticsCount?.todayGeneration),
                        ),
                    _buildValueBoxOrShimmer(
                          isLoading: state.isLoadingAnalytics,
                          image: AppImages.totalYield,
                          title: StringKeys.totalYield,
                          value:  ConversionUtils.formatPower(cubit.state.analyticsCount?.totalGeneration),
                        ),
                    _buildValueBoxOrShimmer(
                          isLoading: state.isLoadingAnalytics,
                          image: AppImages.totalCapacityIcon,
                          title: StringKeys.totalYieldsText,
                          value:  ConversionUtils.formatPower(cubit.state.analyticsCount?.totalKwp),
                        ),
                    SizedBox(
                      height: context.height * 0.8,
                      child: PlantList(),
                    ),
                  ],
                ),
              ),
              desktop: LayoutBuilder(
                builder: (context, constraints) {
                  const double spacing = 20;
                  final double availableWidth = constraints.maxWidth - (spacing * 3);
                  final double cardWidth = (availableWidth / 4).clamp(220, 360);

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                
                        spacing: spacing,
                        runSpacing: spacing,
                        children: [
                          SizedBox(
                            width: cardWidth,
                            child: _buildValueBoxOrShimmer(
                              isLoading: state.isLoadingAnalytics,
                              image: AppImages.currentPower,
                              title: StringKeys.currentPowerText,
                              value: ConversionUtils.formatPower(
                                cubit.state.analyticsCount?.currentPower,
                              ),
                            ),
                          ),
                          SizedBox(
                            width: cardWidth,
                            child: _buildValueBoxOrShimmer(
                              isLoading: state.isLoadingAnalytics,
                              image: AppImages.todayYield,
                              title: StringKeys.todayYield,
                              value: ConversionUtils.formatPower(
                                cubit.state.analyticsCount?.todayGeneration,
                              ),
                            ),
                          ),
                          SizedBox(
                            width: cardWidth,
                            child: _buildValueBoxOrShimmer(
                              isLoading: state.isLoadingAnalytics,
                              image: AppImages.totalYield,
                              title: StringKeys.totalYield,
                              value: ConversionUtils.formatPower(
                                cubit.state.analyticsCount?.totalGeneration,
                              ),
                            ),
                          ),
                          SizedBox(
                            width: cardWidth,
                            child: _buildValueBoxOrShimmer(
                              isLoading: state.isLoadingAnalytics,
                              image: AppImages.totalCapacityIcon,
                              title: StringKeys.totalYieldsText,
                              value: ConversionUtils.formatPower(
                                cubit.state.analyticsCount?.totalKwp,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const Gap(16),
                      Expanded(
                        child: PlantList(),
                      ),
                    ],
                  );
                },
              ),
            );

        
      }
    ));
  }

  Widget _buildValueBoxOrShimmer({
    required bool isLoading,
    required String image,
    required String title,
    required String value,
  }) {
    if (isLoading) {
      return const ValueBoxShimmer();
    }
    return ValueBox(
      image: image,
      title: title,
      value: value,
    );
  }
}
   