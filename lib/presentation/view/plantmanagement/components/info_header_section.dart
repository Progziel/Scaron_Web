import 'package:flutter/material.dart';
class SectionHeader extends StatelessWidget {
  final String title;
  const SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(width: 4, height: 26, color: Colors.orange),
        const SizedBox(width: 8),
        Text(title,
            style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.orange)),
      ],
    );
  }
}