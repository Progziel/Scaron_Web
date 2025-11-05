import 'package:elios_app/core/styles/app_styles.dart';
import 'package:flutter/material.dart';

// New Widget Class for Status Indicator
class PlantIndicator extends StatelessWidget {
  final String status;

  const PlantIndicator({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    Color statusColor;
    Color dotColor;
    Color textColor;

    switch (status.toLowerCase()) {
      case 'online':
        statusColor = Color(0xffE0FFDD);
        dotColor = Color(0xff17B26A);
        textColor = Colors.black;
        break;
      case 'offline':
        statusColor = Colors.grey.withOpacity(0.1);
        textColor = Colors.black;
        dotColor = textColor;
        break;
      case 'faults':
        statusColor = Color(0xffFFE0DD);
        textColor = Color(0xffDD6B6B);
        dotColor = Color(0xffEA4141);
        break;
      default:
        statusColor = Colors.grey.withOpacity(0.1);
        textColor = Colors.black;
        dotColor = textColor;
    }

    return Container(
      decoration: BoxDecoration(
        color: statusColor,
        borderRadius: BorderRadius.circular(25),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              color: dotColor,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            status,
            style: AppStyles.body1(
              color: textColor,
              
            ),
          ),
        ],
      ),
    );
  }
}

// New Widget Class for Status Indicator
class UserIndicator extends StatelessWidget {
  final bool status;
  final String statusText;

  const UserIndicator({super.key, required this.status, required this.statusText});

  @override
  Widget build(BuildContext context) {
    Color statusColor;
    Color dotColor;
    Color textColor;

    switch (status) {
      case true:
        statusColor = Color(0xffE0FFDD);
        dotColor = Color(0xff17B26A);
        textColor = Colors.black;
        break;
      case false:
        statusColor = Colors.grey.withOpacity(0.1);
        textColor = Colors.black;
        dotColor = textColor;
        break;
     

    }

    return Container(
      decoration: BoxDecoration(
        color: statusColor,
        borderRadius: BorderRadius.circular(25),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              color: dotColor,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            statusText ?? '',
            style: AppStyles.body1(
              color: textColor,
              
            ),
          ),
        ],
      ),
    );
  }
}
