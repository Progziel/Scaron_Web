import 'package:elios_app/core/styles/app_images.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/elios_container_layout.dart';
import 'package:elios_app/core/widgets/elios_png_asset.dart';
import 'package:elios_app/presentation/logic/device_detail/device_detail_cubit.dart';
import 'package:elios_app/presentation/logic/device_detail/device_detail_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class DeviceWeatherComponent extends StatelessWidget {
  final bool useExpanded;

  const DeviceWeatherComponent({super.key, this.useExpanded = true});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeviceDetailCubit, DeviceDetailState>(
      builder: (context, state) {
        final weather = state.deviceDetail?.deviceOverview?.weather;
        final temperature = weather?.temperature?.toStringAsFixed(0) ?? '--';
        final description = weather?.weatherDescription ??StringKeys.noDataFound;
        final dayOfWeek = DateFormat('EEEE').format(DateTime.now());

        final content = EliosContainerLayout(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      const Text(
                        StringKeys.weatherTodayText,
                       
                        style: TextStyle(
                          color: Color(0xff4A4A68),
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Row(
                        children: [
                          const Icon(Icons.calendar_today,
                              size: 12, color: Colors.orange),
                          const SizedBox(width: 4),
                          Text(
                            dayOfWeek,
                            style: const TextStyle(
                              color: Color(0xffADADB4),
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      Text(
                        "$temperature°C",
                        style: const TextStyle(
                          color: Color(0xff4A4A68),
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        description,
                        style: const TextStyle(
                          color: Color(0xffADADB4),
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                EliosPngAsset(image: AppImages.weather, width: 60, height: 60),
              ],
            ),
          ),
        );

        return useExpanded ? Expanded(child: content) : content;
      },
    );
  }
}

