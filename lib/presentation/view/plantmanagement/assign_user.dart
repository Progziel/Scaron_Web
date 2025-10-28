
import 'package:elios_app/core/widgets/elios_responsiveness.dart';

import 'package:elios_app/presentation/view/plantmanagement/components/assign_user_form.dart' show AssignUserForm;
import 'package:flutter/material.dart';

class AssignUserTab extends StatefulWidget {
  final VoidCallback nextTab;
  final VoidCallback previousTab;

  const AssignUserTab({
    super.key,
    required this.nextTab,
    required this.previousTab,
  });

  @override
  _AssignUserTabState createState() => _AssignUserTabState();
}

class _AssignUserTabState extends State<AssignUserTab> {
  final List<Map<String, String>> users = [
    {'email': 'james.anderson@example.com', 'name': 'James Anderson'},
    {'email': 'emily.parker@example.com', 'name': 'Emily Parker'},
    {'email': 'david.smith@example.com', 'name': 'David Smith'},
    {'email': 'olivia.m@example.com', 'name': 'Olivia M'},
    {'email': 'ethan.brooks@example.com', 'name': 'Ethan Brooks'},
  ];

  @override
  Widget build(BuildContext context) {
    return EliosResponsiveness(
      mobile: SingleChildScrollView(
        child: AssignUserForm(
          users: users,
          onNext: widget.nextTab,
          onBack: widget.previousTab,
        ),
      ),
      desktop: SingleChildScrollView(
        child: AssignUserForm(
          users: users,
          onNext: widget.nextTab,
          onBack: widget.previousTab,
        ),
      ),
    );
  }
}

