import 'package:elios_app/core/utils/extension.dart';
import 'package:elios_app/core/widgets/elios_responsiveness.dart';
import 'package:elios_app/presentation/view/devicemanagement/components/generator_logs_tab.dart';
import 'package:elios_app/presentation/view/devicemanagement/components/generator_tabs.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class Generatortabbarview extends StatelessWidget {
  final String goodsId;
  final String email;
  const Generatortabbarview({super.key, required this.tabController, required this.goodsId, required this.email});
  final TabController tabController;

  @override
  Widget build(BuildContext context) {
    return  TabBarView(
          physics: const NeverScrollableScrollPhysics(),
          controller: tabController,
          children: [
            EliosResponsiveness(
              mobile: SizedBox(
                height: context.height * 0.8,
                child:  GeneratorInfoTab(goodsId: goodsId, email: email,),
              ),
              desktop: GeneratorInfoTab(goodsId: goodsId, email: email,),
            ),
            // EliosResponsiveness(
            //   mobile: SizedBox(
            //     height: context.height * 0.8,
            //     child:  GeneratorLogsTab(),
            //   ),
            //   desktop:  GeneratorLogsTab(),
            // ),
            
          ]);
    
  }
}
