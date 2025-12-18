import 'package:elios_app/presentation/view/devicemanagement/components/generator_log.dart';
import 'package:flutter/material.dart';

class GeneratorStatusChip extends StatelessWidget {
  final LogStatus status;

  const GeneratorStatusChip({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    Color backgroundColor;
    Color textColor;
    String text;

    switch (status) {
      case LogStatus.on:
        backgroundColor = Colors.green.shade100;
        textColor = Colors.green.shade800;
        text = 'On';
        break;
      case LogStatus.off:
        backgroundColor = Colors.red.shade100;
        textColor = Colors.red.shade800;
        text = 'Off';
        break;
      case LogStatus.starting:
        backgroundColor = Colors.orange.shade100;
        textColor = Colors.orange.shade800;
        text = 'Starting';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}