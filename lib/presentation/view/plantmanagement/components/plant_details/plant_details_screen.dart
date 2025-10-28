import 'package:elios_app/core/widgets/elios_responsiveness.dart';
import 'package:elios_app/presentation/view/plantmanagement/components/plant_details/components/plant_detail_tab_bar.dart';
import 'package:flutter/material.dart';

import 'components/plant_detail_tab_view/plant_detail_tab_view.dart';

class PlantDetailsScreen extends StatefulWidget {
  const PlantDetailsScreen({super.key});

  @override
  State<PlantDetailsScreen> createState() => _PlantDetailsScreenState();
}

class _PlantDetailsScreenState extends State<PlantDetailsScreen>
    with SingleTickerProviderStateMixin {
  late TabController tabController;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 4, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return EliosResponsiveness(
      mobile: Column(
        children: [
          PlantDetailTabBar(tabController: tabController),
          Expanded(child: PlantDetailTabView(tabController: tabController)),
        ],
      ),
      desktop: Column(
        children: [
          PlantDetailTabBar(tabController: tabController),
          Expanded(child: PlantDetailTabView(tabController: tabController)),
        ],
      ),
    );
  }
}
