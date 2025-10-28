import 'package:flutter/material.dart';
import 'package:elios_app/presentation/view/home/components/side_panel/components/side_panel_item.dart';
import 'package:gap/gap.dart';
import '../../../../../../core/styles/theme/app_color.dart';

class SidePanelItemWidget extends StatelessWidget {
  final bool isSelected;
  final bool isExpanded;
  final VoidCallback onTap;
  final VoidCallback? onExpansionTap;
  final SidePanelItem item;

  const SidePanelItemWidget({
    super.key,
    required this.isSelected,
    required this.isExpanded,
    required this.item,
    required this.onTap,
    this.onExpansionTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.primary : Color(0xffF5F5F5),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(8),
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
            child: Row(
              children: [
                if (item.image != null)
                  Image.asset(
                    item.image!,
                    color: (isSelected ? AppColors.white : Color(0xff4A4A68)),
                  ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    item.title,
                    style: TextStyle(
                      fontSize: 18,
                      color: (isSelected ? AppColors.white : Color(0xff4A4A68)),
                      fontWeight:
                          isSelected ? FontWeight.w700 : FontWeight.w600,
                    ),
                  ),
                ),
                if (item.children.isNotEmpty) ...[
                  InkWell(
                    onTap: onExpansionTap ?? onTap,
                    child: Icon(
                      isExpanded
                          ? Icons.keyboard_arrow_up_rounded
                          : Icons.keyboard_arrow_down_rounded,
                      color: isSelected ? AppColors.white : AppColors.black,
                      size: 24,
                    ),
                  ),
                  Gap(5),
                ] else ...[
                  Gap(5),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
