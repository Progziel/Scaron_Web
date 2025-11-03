import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/utils/extension.dart';
import 'package:elios_app/core/widgets/value_box.dart';
import 'package:elios_app/presentation/logic/plant_management/plant_cubit.dart';
import 'package:elios_app/presentation/logic/plant_management/plant_state.dart';
import 'package:elios_app/presentation/view/plantmanagement/enance_plant_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/core/widgets/elios_responsiveness.dart';
import 'package:gap/gap.dart';
import 'package:elios_app/core/styles/app_images.dart';
import 'package:elios_app/core/widgets/shimmer/table_shimmer.dart';

class PlantmanagmentScreeen extends StatelessWidget {
  const PlantmanagmentScreeen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<PlantListCubit>(
      create: (context) => PlantListCubit(),
      child: Builder(builder: (context) {
        return BlocBuilder<PlantListCubit, PlantListState>(
          builder: (context, state) {
            return EliosResponsiveness(
              mobile: SingleChildScrollView(
                child: Column(
                  spacing: 10,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildValueBoxOrShimmer(
                      isLoading: state.isLoadingAnalytics,
                      image: AppImages.dashboard,
                      title: StringKeys.currentPowerText,
                      value: "0 kW",
                    ),
                    _buildValueBoxOrShimmer(
                      isLoading: state.isLoadingAnalytics,
                      image: AppImages.dashboard,
                      title: StringKeys.totalYieldText,
                      value: "0 kWh",
                    ),
                    _buildValueBoxOrShimmer(
                      isLoading: state.isLoadingAnalytics,
                      image: AppImages.dashboard,
                      title: StringKeys.monthlyYieldText,
                      value: "0 kWh",
                    ),
                    _buildValueBoxOrShimmer(
                      isLoading: state.isLoadingAnalytics,
                      image: AppImages.dashboard,
                      title: StringKeys.totalYieldsText,
                      value: "0 kWp",
                    ),
                    SizedBox(
                      height: context.height * 0.8,
                      child: PlantList(),
                    ),
                  ],
                ),
              ),
              desktop: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    spacing: 10,
                    children: [
                      Expanded(
                        child: _buildValueBoxOrShimmer(
                          isLoading: state.isLoadingAnalytics,
                          image: AppImages.dashboard,
                          title: StringKeys.currentPowerText,
                          value: "0 kW",
                        ),
                      ),
                      Expanded(
                        child: _buildValueBoxOrShimmer(
                          isLoading: state.isLoadingAnalytics,
                          image: AppImages.dashboard,
                          title: StringKeys.totalYieldText,
                          value: "0 kWh",
                        ),
                      ),
                      Expanded(
                        child: _buildValueBoxOrShimmer(
                          isLoading: state.isLoadingAnalytics,
                          image: AppImages.dashboard,
                          title: StringKeys.monthlyYieldText,
                          value: "0 kWh",
                        ),
                      ),
                      Expanded(
                        child: _buildValueBoxOrShimmer(
                          isLoading: state.isLoadingAnalytics,
                          image: AppImages.dashboard,
                          title: StringKeys.totalYieldsText,
                          value: "0 kWp",
                        ),
                      ),
                    ],
                  ),
                  Gap(10),
                  SizedBox(
                    height: context.height * 0.7,
                    child: PlantList(),
                  ),
                ],
              ),
            );
          },
        );
      }),
    );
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
