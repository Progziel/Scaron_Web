import 'package:elios_app/core/widgets/elios_responsiveness.dart';

import 'package:flutter/material.dart';

import 'components/basic_info_form.dart';

class UpdateBasicInfoTabScreen extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final VoidCallback nextTab;

  const UpdateBasicInfoTabScreen({
    super.key,
    required this.formKey,
    required this.nextTab,
  });

  @override
  Widget build(BuildContext context) {
    return EliosResponsiveness(
      mobile: SingleChildScrollView(
        child: UpdateBasicInfoForm(formKey: formKey, nextTab: nextTab, rowLayout: false),
      ),
      desktop: SingleChildScrollView(
        child: UpdateBasicInfoForm(formKey: formKey, nextTab: nextTab, rowLayout: true),
      ),
    );
  }
}