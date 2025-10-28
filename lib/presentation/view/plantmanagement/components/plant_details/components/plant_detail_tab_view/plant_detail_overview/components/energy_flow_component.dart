import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/widgets/spider_view/energy_model.dart';
import 'package:flutter/material.dart';
import '../../../../../../../../../core/styles/app_images.dart';
import '../../../../../../../../../core/widgets/elios_container_layout.dart';
import '../../../../../../../../../core/widgets/elios_png_asset.dart';
import '../../../../../../../../../core/widgets/spider_view/spider_view.dart';

class EnergyFlowComponent extends StatelessWidget {
  const EnergyFlowComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return EliosContainerLayout(
        child: SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Text(StringKeys.energyFlowText,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Color(0xff4A4A68),
                  )),
              Spacer(),
              EliosPngAsset(image: AppImages.clock),
              Text("12: 09",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w700,
                    color: Color(0xff333333),
                  )),
            ],
          ),
          Divider(),
          SizedBox(
            height: 500,
            child: SpiderView(root: EnergyNode.root),
          ),
        ],
      ),
    ));
  }
}
