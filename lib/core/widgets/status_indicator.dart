import 'package:flutter/material.dart';

class StatusIndicator extends StatelessWidget {
  const StatusIndicator({
    super.key,
    required this.label,
    required this.dotColor,
    required this.bgColor,
    this.textStyle,
  });
  final String label;
  final Color dotColor;
  final Color bgColor;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: dotColor,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                label,
                style: textStyle ??
                    TextStyle(
                      fontWeight: FontWeight.w500,
                      color: Color(0xff605F5F),
                      fontSize: 18,
                    ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
