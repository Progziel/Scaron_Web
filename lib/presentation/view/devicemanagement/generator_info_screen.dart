import 'package:elios_app/presentation/view/devicemanagement/components/generatortabbarview.dart';
import 'package:elios_app/presentation/view/devicemanagement/components/generatortabbdar.dart';
import 'package:flutter/material.dart';
import '../../../core/widgets/elios_responsiveness.dart';

class GeneratorinfoScreen extends StatefulWidget {
  const GeneratorinfoScreen({super.key});

  @override
  State<GeneratorinfoScreen> createState() => _GeneratorinfoScreenState();
}

class _GeneratorinfoScreenState extends State<GeneratorinfoScreen>
    with SingleTickerProviderStateMixin {
  late TabController tabController;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return EliosResponsiveness(
      mobile: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Generatortabbdar(tabController: tabController),
          Expanded(child: Generatortabbarview(tabController: tabController)),
        ],
      ),
      desktop: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Generatortabbdar(tabController: tabController),
          Expanded(child: Generatortabbarview(tabController: tabController)),
        ],
      ),
    );
  }
}
