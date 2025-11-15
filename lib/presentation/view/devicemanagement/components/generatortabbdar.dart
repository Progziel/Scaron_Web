
import 'package:elios_app/core/widgets/elios_switch.dart';
import 'package:flutter/material.dart';
import '../../../../core/widgets/elios_tab_bar.dart';

class Generatortabbdar extends StatelessWidget {
  const Generatortabbdar({super.key, required this.tabController});
  final TabController tabController;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          EliosTabBar(
            tabController: tabController,
            // tabs: ["Generator Info", "Generator Logs",],
            tabs: ["Generator Info"],
          ),
        //   Spacer(),
        //  Row(
        //     children: [
        //       Text(
        //         'Generator Control',
        //         style: Theme.of(context).textTheme.bodyMedium,
        //       ),
        //       const SizedBox(width: 8),
        //         EliosSwitch(
        //                   value:false,
        //                   onChanged: (value) {
                           
        //                   },
        //                 ),
        
        //     ],
        //   ),
        ],
      ),
    );
  }
}
