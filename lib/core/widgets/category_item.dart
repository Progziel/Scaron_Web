import 'package:flutter/material.dart';
import 'package:elios_app/core/styles/app_images.dart';

import '../styles/theme/app_color.dart';

class CategoryItem extends StatelessWidget {
  const CategoryItem({
    super.key,
    required this.image,
    required this.isSelected,
    required this.onTap,
  });
  final bool isSelected;
  final String image;
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: isSelected
              ? Color(0xffCDEBFE)
              : AppColors.grey.withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Image.asset(
          // image,
          AppImages.realState,
          color: isSelected ? AppColors.primary : Color(0xff121212),
        ),
      ),
    );
  }
}
