import 'package:elios_app/core/translation/string_keys.dart';
import 'package:flutter/material.dart';

class ProblemDescriptionCard extends StatelessWidget {
  const ProblemDescriptionCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Text(
        StringKeys.batterydescription,
        style: TextStyle(
          fontSize: 16,
          color: Color(0xff797979),
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
