import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/elios_container_layout.dart';
import 'package:elios_app/navigation/app_navigation.dart';
import 'package:elios_app/presentation/logic/plant_management/plant_detail/plant_detail_cubit.dart';
import 'package:elios_app/presentation/logic/plant_management/plant_detail/plant_detail_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import '../../../../../../../core/styles/app_images.dart';
import '../../../../../../../core/widgets/elios_png_asset.dart';
import '../../../../../../../navigation/route_name.dart';

class ToFromGridAndGenerator extends StatelessWidget {
  const ToFromGridAndGenerator({super.key});

  @override 
  Widget build(BuildContext context) {
    return BlocBuilder<PlantDetailCubit, PlantDetailState>(

      builder: (context,state) {
    //  final  cubit = context.read<PlantDetailCubit>();
    //  final  state = cubit.state;
        return Row(
          children: [
            Expanded(
              flex: 2,
              child: EliosContainerLayout(
                child: Row(
                  children: [
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                StringKeys.toGridText,
                                style: TextStyle(
                                  color: Color(0xff4A4A68),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                "-- MWh",
                                style: TextStyle(
                                  color: Colors.orange[300],
                                  fontWeight: FontWeight.w700,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                          EliosPngAsset(image: AppImages.toGrid),
                        ],
                      ),
                    ),
                    Container(
                      width: 1,
                      height: 50,
                      color: Colors.grey.shade300,
                      margin: const EdgeInsets.symmetric(horizontal: 12),
                    ),
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                 StringKeys.fromGridText,
                                style: TextStyle(
                                  color: Color(0xff4A4A68),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                "-- MWh",
                                style: TextStyle(
                                  color: Colors.orange[300],
                                  fontWeight: FontWeight.w700,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                          EliosPngAsset(image: AppImages.fromGrid),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Gap(10),
            Expanded(
              flex: 1,
              child: InkWell(
                onTap: () {
                  AppNavigation.pushNamed(RouteName.generatorinfo);
                },
                child: EliosContainerLayout(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            StringKeys.generatorText,
                            style: TextStyle(
                              color: Color(0xff4A4A68),
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            "-- MWh",
                            style: TextStyle(
                              color: Colors.orange[300],
                              fontWeight: FontWeight.w700,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                      EliosPngAsset(image: AppImages.generator),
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
