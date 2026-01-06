import 'package:elios_app/core/widgets/elios_responsiveness.dart';
import 'package:elios_app/presentation/view/plantmanagement/plant_details/components/plant_detail_tab_bar.dart';
import 'package:flutter/material.dart';
import 'plant_detail_tab_view/plant_detail_tab_view.dart';

class PlantDetailsScreen extends StatefulWidget {
  final String plantName;
  final String autoId;
  final String email;
  final String sign;
  final String plantId;
  const PlantDetailsScreen({
    super.key,
    required this.plantName,
    required this.autoId,
    required this.email,
    required this.sign,
    required this.plantId,
  });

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
          PlantDetailTabBar(
              tabController: tabController, plantId: widget.plantId),
          Expanded(
              child: PlantDetailTabView(
            tabController: tabController,
            plantName: widget.plantName,
            autoId: widget.autoId,
            email: widget.email,
            sign: widget.sign,
            plantId: widget.plantId,
          )),
        ],
      ),
      desktop: Column(
        children: [
          PlantDetailTabBar(
              tabController: tabController, plantId: widget.plantId),
          Expanded(
              child: PlantDetailTabView(
            tabController: tabController,
            plantName: widget.plantName,
            autoId: widget.autoId,
            email: widget.email,
            sign: widget.sign,
            plantId: widget.plantId,
          )),
        ],
      ),
    );
  }
}
