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
                    ValueBox(
                      image: AppImages.dashboard,
                      title:  StringKeys.currentPowerText,
                      value: "3.48 kW",
                    ),
                    ValueBox(
                        image: AppImages.dashboard,
                        title: StringKeys.totalYieldText,
                        value: "16.7kWh"),
                    ValueBox(
                        image: AppImages.dashboard,
                        title:  StringKeys.monthlyYieldText,
                        value: "936.9kWh"),
                    ValueBox( 
                        image: AppImages.dashboard,
                        title:  StringKeys.totalYieldsText,
                        value: "24.96Mkh"),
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
                        child: ValueBox(
                          image: AppImages.dashboard,
                          title: StringKeys.currentPowerText,
                          value: "3.48 kW",
                        ),
                      ),
                      Expanded(
                        child: ValueBox(
                            image: AppImages.dashboard,
                            title: StringKeys.totalYieldText,
                            value: "16.7kWh"),
                      ),
                      Expanded(
                        child: ValueBox(
                            image: AppImages.dashboard,
                            title:StringKeys.monthlyYieldText,
                            value: "936.9kWh"),
                      ),
                      Expanded(
                        child: ValueBox(
                            image: AppImages.dashboard,
                            title: StringKeys.totalYieldsText,
                            value: "24.96Mkh"),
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
}
