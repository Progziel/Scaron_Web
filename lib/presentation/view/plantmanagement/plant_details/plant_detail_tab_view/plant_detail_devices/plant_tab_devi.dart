import 'package:elios_app/core/styles/app_styles.dart';
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:flutter/material.dart';

class PlantDetailDevicesTabBar extends StatelessWidget {
  const PlantDetailDevicesTabBar({super.key, required this.tabController});
  final TabController tabController;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(12),
          bottomLeft: Radius.circular(12),
        ),
        border: Border.all(color: Colors.grey[200]!, width: 1),
      ),
      child: Column(
        children: [
          _buildVerticalTab(0, StringKeys.inverterText),

          _buildVerticalTab(1, StringKeys.batteryText),
        ],
      ),
    );
  }

  Widget _buildVerticalTab(int index, String title) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(color: Colors.grey[200]!, width: 0.5),
          ),
        ),
        child: InkWell(
          onTap: () => tabController.animateTo(index),
          child: AnimatedBuilder(
            animation: tabController,
            builder: (context, child) {
              final isSelected = tabController.index == index;
              return Container(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                decoration: BoxDecoration(
                  color: isSelected ? Color(0xffFFEBCE) : Color(0xffF9F9F9),
                  border: Border(
                    left: BorderSide(
                      color: isSelected ? Color(0xffFFEBCE) : Color(0xffF9F9F9),
                      width: 3,
                    ),
                  ),
                ),
                child: Text(
                  title,
                  style: AppStyles.subHeading(
                    color: Color(0xff4A4A4A),
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                    // fontSize: 14,
                  ),
                  textAlign: TextAlign.center,
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
