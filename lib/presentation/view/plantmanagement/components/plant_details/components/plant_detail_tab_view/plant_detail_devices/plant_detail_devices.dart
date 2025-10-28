import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/utils/extension.dart';
import 'package:elios_app/core/widgets/elios_container_layout.dart';
import 'package:elios_app/core/widgets/elios_search_field.dart';
import 'package:elios_app/core/widgets/overlays/filter_overlay/user_filter.dart';
import 'package:elios_app/data/models/user_model/user_model.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'components/plant_detail_devices_tab_bar.dart';
import 'components/plant_detail_devices_tab_view/plant_detail_devices_tab_view.dart';

class PlantDetailDevices extends StatefulWidget {
  const PlantDetailDevices({super.key});

  @override
  State<PlantDetailDevices> createState() => _PlantDetailDevicesState();
}

class _PlantDetailDevicesState extends State<PlantDetailDevices>
    with SingleTickerProviderStateMixin {
  late TabController tabController;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return EliosContainerLayout(
        child: Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              StringKeys.deviceuserText
            ),
            Spacer(),
            SizedBox(
              width: 200,
              child: EliosSearchField(
                onChanged: (val) {},
              ),
            ),
            Gap(10),
               UserFilter(
                    userRole: UserRole.admin, // Default role, can be adjusted
                    isDashboardFilter: true, 
                  ),
            Gap(10),
          ],
        ),
        SizedBox(
          height: context.height * 0.8,
          child: Row(
            children: [
              PlantDetailDevicesTabBar(tabController: tabController),
              Expanded(
                child: PlantDetailDevicesTabView(tabController: tabController),
              )
            ],
          ),
        )
      ],
    ));
  }
}
