import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/utils/extension.dart';
import 'package:elios_app/core/widgets/elios_container_layout.dart';
import 'package:elios_app/core/widgets/elios_search_field.dart';
import 'package:elios_app/core/widgets/overlays/filter_overlay/user_filter.dart';
import 'package:elios_app/data/models/user_model/user_model.dart';
import 'package:elios_app/presentation/logic/plant_management/plant_device/plant_device_cubit.dart';
import 'package:elios_app/presentation/logic/plant_management/plant_device/plant_device_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'plant_tab_devi.dart';
import 'plant_detail_devices_tab_view/plant_tab_devi.dart';

class PlantDetailDevices extends StatefulWidget {
  const PlantDetailDevices({super.key, required this.autoId, required this.email});
  final String autoId;
  final String email;
  @override
  State<PlantDetailDevices> createState() => _PlantDetailDevicesState();
}

class _PlantDetailDevicesState extends State<PlantDetailDevices>
    with SingleTickerProviderStateMixin {
  late TabController tabController;

   @override
  void initState() {
    super.initState();
    tabController = TabController(length: 2, vsync: this);
    tabController.addListener(() {
      if (tabController.indexIsChanging) {
        context.read<PlantDeviceCubit>().updateSelectedTab(tabController.index);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return EliosContainerLayout(
        child: Column(
      children: [
        // Row(
        //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //   children: [
        //     Text(
        //       StringKeys.deviceuserText
        //     ),
        //     Spacer(),
        //     SizedBox(
        //       width: 200,
        //       child: EliosSearchField(
        //         onChanged: (val) {},
        //       ),
        //     ),
            
        //     Gap(10),
        //   ],
        // ),
        SizedBox(
          height: context.height * 0.8,
          child: BlocBuilder<PlantDeviceCubit, PlantDeviceState>(
            builder: (context, state) {
              return Row(
                children: [
                  PlantDetailDevicesTabBar(tabController: tabController),
                  Expanded(
                    child: PlantDetailDevicesTabView(tabController: tabController),
                  )
                ],
              );
            }
          ),
        )
      ],
    ));
  }
}
