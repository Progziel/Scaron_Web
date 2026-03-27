import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/presentation/view/alerts/components/alerts_detail/alert_time_graph.dart'
    show AlertTimeGraph;
import 'package:elios_app/presentation/view/alerts/components/alerts_detail/problem_secription_card.dart'
    show ProblemDescriptionCard;
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import '../../../../../core/widgets/elios_container_layout.dart';

class AlertProblemDescriptionComponent extends StatelessWidget {
  const AlertProblemDescriptionComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return EliosContainerLayout(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            StringKeys.problemdescriptionText,
            style: TextStyle(
               fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Color(0xff4A4A68),
            ),
          ),
          const Gap(16),
          const ProblemDescriptionCard(),
          const Gap(20),
          const Text(
            StringKeys.alerttimetext,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Color(0xff4A4A68),
            ),
          ),
          const Gap(16),
          const AlertTimeGraph(),
        ],
      ),
    );
  }
}
