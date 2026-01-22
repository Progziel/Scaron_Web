import 'package:elios_app/core/widgets/elios_responsiveness.dart';
import 'package:elios_app/presentation/view/plantmanagement/add_plant/components/basic_info_form.dart';
import 'package:flutter/material.dart';

class BasicInfoTabScreen extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final VoidCallback nextTab;

  const BasicInfoTabScreen({
    super.key,
    required this.formKey,
    required this.nextTab,
  });

  @override
  Widget build(BuildContext context) {
    return EliosResponsiveness(
      mobile: SingleChildScrollView(
        child:
            BasicInfoForm(formKey: formKey, nextTab: nextTab, rowLayout: false),
      ),
      desktop: SingleChildScrollView(
        child:
            BasicInfoForm(formKey: formKey, nextTab: nextTab, rowLayout: true),
      ),
    );
  }
}
