import 'package:flutter/material.dart';

class StepConnector extends StatelessWidget {
  final TabController tabController;
  final int index;

  const StepConnector({
    super.key,
    required this.tabController,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: tabController,
      builder: (context, _) {
        final isActive = tabController.index > index;
        return Container(
          width: 40,
          height: 2,
          color: isActive ? Colors.orange : Colors.grey[300],
        );
      },
    );
  }
}
