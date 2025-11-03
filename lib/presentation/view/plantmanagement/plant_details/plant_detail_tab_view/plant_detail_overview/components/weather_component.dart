import 'package:elios_app/core/styles/app_styles.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/utils/date_helpers.dart';
import 'package:elios_app/presentation/logic/plant_management/plant_alerts/plant_alert_state.dart';
import 'package:elios_app/presentation/logic/plant_management/plant_detail/plant_detail_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../../../core/styles/app_images.dart';
import '../../../../../../../core/widgets/elios_container_layout.dart';
import '../../../../../../../core/widgets/elios_png_asset.dart';
import '../../../../../../logic/plant_management/plant_detail/plant_detail_state.dart';

class WeatherComponent extends StatelessWidget {
  
  const WeatherComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PlantDetailCubit, PlantDetailState>(
      builder: (context,state) {
        final cubit = context.read<PlantDetailCubit>();
        return Expanded(
          child: EliosContainerLayout(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                       StringKeys.weathertodtext,
                        style: AppStyles.subHeading2()
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Icon(Icons.calendar_today,
                              size: 15, color: Colors.orange),
                          const SizedBox(width: 6),
                          Text(
                           DateHelpers.formatDateICU(DateTime.now()),
                            style: AppStyles.body2()
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        "${cubit.state.plantOverView?.weather?.temperature}°C",
                        style: AppStyles.heading()
                      ),
                      const SizedBox(height: 4),
                      const Text(
                       StringKeys.midRainText,
                        style: TextStyle(
                          color: Color(0xffADADB4),
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  EliosPngAsset(image: AppImages.weather),
                ],
              ),
            ),
          ),
        );
      }
    );
    
  }
}
