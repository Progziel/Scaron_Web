import 'package:elios_app/core/translation/string_keys.dart';
import 'package:flutter/material.dart';
import '../../../../../../../../../core/styles/app_images.dart';
import '../../../../../../../../../core/widgets/elios_container_layout.dart';
import '../../../../../../../../../core/widgets/elios_png_asset.dart';

class WeatherComponent extends StatelessWidget {
  const WeatherComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: EliosContainerLayout(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 7),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                   StringKeys.weathertodtext,
                    style: TextStyle(
                      color: Color(0xff4A4A68),
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.calendar_today,
                          size: 16, color: Colors.orange),
                      const SizedBox(width: 6),
                      Text(
                       StringKeys.tuesdayText,
                        style: TextStyle(
                          color: Color(0xffADADB4),
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "17°C",
                    style: TextStyle(
                      color: Color(0xff4A4A68),
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                    ),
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
}
