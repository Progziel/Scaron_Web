import 'package:flutter/material.dart';

class StepTabIndicator extends StatelessWidget {
  final TabController tabController;
  final int index;
  final String number;
  final String title;
  final String subtitle;
  final VoidCallback? onTabTap;

  const StepTabIndicator({
    super.key,
    required this.tabController,
    required this.index,
    required this.number,
    required this.title,
    required this.subtitle,
    this.onTabTap,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: tabController,
      builder: (context, _) {
        final isSelected = tabController.index == index;
        final isCompleted = tabController.index > index;

        return GestureDetector(
          onTap: () {
            if (onTabTap != null) {
              onTabTap!();
            } else {
              tabController.animateTo(index);
            }
          },
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 50,
                height: 60,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: (isSelected || isCompleted)
                        ? Colors.orange
                        : Colors.grey[300]!,
                    width: 2,
                  ),
                ),
                child: Center(
                  child: Text(
                    number,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: isSelected || isCompleted
                          ? Colors.orange
                          : Colors.grey,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight:
                          isSelected ? FontWeight.bold : FontWeight.w500,
                      color: isSelected
                          ? Colors.orange
                          : (isCompleted ? Colors.black : Colors.grey),
                    ),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
