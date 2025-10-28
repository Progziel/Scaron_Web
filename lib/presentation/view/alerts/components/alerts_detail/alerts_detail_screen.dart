import 'package:elios_app/core/utils/extension.dart';
import 'package:elios_app/presentation/view/alerts/components/alerts_detail/alert_info_section.dart'
    show AlertInfoSection;
import 'package:elios_app/presentation/view/alerts/components/alerts_detail/alert_problem_description_component.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class AlertsDetailScreen extends StatelessWidget {
  const AlertsDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Gap(10),
        SizedBox(
            height: context.height * 0.25, child: const AlertInfoSection()),
        const Gap(10),
        const AlertProblemDescriptionComponent(),
      ],
    );
  }
}
