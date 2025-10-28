import 'package:elios_app/presentation/view/reportings/components/reporting_tab_bar.dart';
import 'package:elios_app/presentation/view/reportings/components/reporting_tab_view.dart';
import 'package:flutter/material.dart';
import '../../../core/widgets/elios_responsiveness.dart';

class ReportingScreen extends StatefulWidget {
  const ReportingScreen({super.key});

  @override
  State<ReportingScreen> createState() => _ReportingScreenState();
}

class _ReportingScreenState extends State<ReportingScreen>
    with SingleTickerProviderStateMixin {
  late TabController tabController;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 3, vsync: this);
  }

  @override
  
  Widget build(BuildContext context) {
    return EliosResponsiveness(
      mobile: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ReportingTabBar(tabController: tabController),
          Expanded(child: ReportingTabView(tabController: tabController)),
        ],
      ),
      desktop: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ReportingTabBar(tabController: tabController),
          Expanded(child: ReportingTabView(tabController: tabController)),
        ],
      ),
    );
  }
}
