import 'package:elios_app/core/widgets/elios_responsiveness.dart';
import 'package:elios_app/presentation/view/plantmanagement/components/basic_info_form.dart';

import 'package:flutter/material.dart';
class BasicInfoTabScreen extends StatelessWidget {
  final VoidCallback nextTab;
  const BasicInfoTabScreen({super.key, required this.nextTab});

  @override
  Widget build(BuildContext context) {
    return EliosResponsiveness(
      mobile: SingleChildScrollView(
        child: BasicInfoForm(nextTab: nextTab, rowLayout: false),
      ),
      desktop: SingleChildScrollView(
        child: BasicInfoForm(nextTab: nextTab, rowLayout: true),
      ),
    );
  }
}
