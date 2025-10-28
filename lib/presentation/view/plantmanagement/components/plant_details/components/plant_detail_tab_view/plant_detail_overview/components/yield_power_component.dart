import 'package:elios_app/core/translation/string_keys.dart';
import 'package:flutter/material.dart';
import '../../../../../../../../../core/styles/app_images.dart';
import '../../../../../../../../../core/widgets/elios_container_layout.dart';
import '../../../../../../../../../core/widgets/elios_png_asset.dart';

class YieldPowerComponent extends StatelessWidget {
  const YieldPowerComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        EliosContainerLayout(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                     StringKeys.totalYieldText,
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
                EliosPngAsset(image: AppImages.yield),
              ],
            ),
          ),
        ),
        const SizedBox(height: 5),
        EliosContainerLayout(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      StringKeys.totalPowertext,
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
                EliosPngAsset(image: AppImages.power),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
