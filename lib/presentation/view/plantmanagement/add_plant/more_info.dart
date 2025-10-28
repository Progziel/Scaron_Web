import 'package:elios_app/core/widgets/elios_responsiveness.dart';
import 'package:elios_app/presentation/view/plantmanagement/add_plant/components/more_info_form.dart';
import 'package:flutter/material.dart';

import '../../../logic/plant_management/add_plant/add_plant_cubit.dart';
import '../../../logic/plant_management/add_plant/add_plant_state.dart';

class MoreInfoTabScreen extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final VoidCallback previousTab;
  final VoidCallback onCreate;


  const MoreInfoTabScreen({
    super.key,
    required this.formKey,
    required this.previousTab, required this.onCreate,
   
  });

  @override
  Widget build(BuildContext context) {
    return EliosResponsiveness(
      mobile: SingleChildScrollView(
        child: MoreInfoForm(
          formKey: formKey,
          previousTab: previousTab,
          onCreate: onCreate,
          rowLayout: false, 
        ),
      ),
      desktop: SingleChildScrollView(
        child: MoreInfoForm(
          formKey: formKey,
          previousTab: previousTab,
          onCreate: onCreate,
          rowLayout: true, 
        ),
      ),
    );
  }
}