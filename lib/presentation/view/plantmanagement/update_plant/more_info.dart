import 'package:elios_app/core/widgets/elios_responsiveness.dart';

import 'package:flutter/material.dart';

import 'components/more_info_form.dart';

class UpdateMoreInfoTabScreen extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final VoidCallback previousTab;
  final VoidCallback onCreate;


  const UpdateMoreInfoTabScreen({
    super.key,
    required this.formKey,
    required this.previousTab, required this.onCreate,
   
  });

  @override
  Widget build(BuildContext context) {
    return EliosResponsiveness(
      mobile: SingleChildScrollView(
        child: UpdateMoreInfoForm(
          formKey: formKey,
          previousTab: previousTab,
          onUpdate: onCreate,
          rowLayout: false, 
        ),
      ),
      desktop: SingleChildScrollView(
        child: UpdateMoreInfoForm(
          formKey: formKey,
          previousTab: previousTab,
          onUpdate: onCreate,
          rowLayout: true, 
        ),
      ),
    );
  }
}