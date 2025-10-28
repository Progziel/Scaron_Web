import 'package:elios_app/core/widgets/elios_png_asset.dart';
import 'package:flutter/material.dart';

import '../styles/theme/app_color.dart';

class ValueBox extends StatelessWidget {
  const ValueBox({
    super.key,
    required this.image,
    required this.title,
    required this.value,
  });
  final String title;
  final String value;
  final String image;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: Colors.grey[800],
                      fontSize: 24,
                    ),
              ),
              const SizedBox(height: 50),
              Text(
                value,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: 37,
                      color: AppColors.primary,
                    ),
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Color(0xffFFB319).withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: EliosPngAsset(
              image: image,
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }
}
