import 'package:elios_app/core/widgets/elios_responsiveness.dart';
import 'package:elios_app/presentation/view/plantmanagement/add_plant/components/assign_user_form.dart';
import 'package:flutter/material.dart';

import '../../../logic/plant_management/add_plant/add_plant_cubit.dart';
import '../../../logic/plant_management/add_plant/add_plant_state.dart';

class AssignUserTab extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final VoidCallback nextTab;
  final VoidCallback previousTab;


  const AssignUserTab({
    super.key,
    required this.formKey,
    required this.nextTab,
    required this.previousTab,
  });

  @override
  Widget build(BuildContext context) {
    return EliosResponsiveness(
      mobile: SingleChildScrollView(
        child: AssignUserForm(
          formKey: formKey,
          onNext: nextTab,
          onBack: previousTab,
          
        ),
      ),
      desktop: SingleChildScrollView(
        child: AssignUserForm(
          formKey: formKey,
          onNext: nextTab,
          onBack: previousTab,
        ),
      ),
    );
  }
}