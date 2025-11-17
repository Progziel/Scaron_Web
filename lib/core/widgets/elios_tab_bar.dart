import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import '../styles/theme/app_color.dart';

class EliosTabBar extends StatelessWidget {
  const EliosTabBar({super.key, required this.tabController , required this.tabs});
  final TabController tabController;
  final List<String> tabs;

  @override
  Widget build(BuildContext context){
    return Container(
            decoration: BoxDecoration(
                color: Color(0xff728093).withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(10)),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: TabBar(
                controller: tabController,
                labelPadding: const EdgeInsets.symmetric(horizontal: 50),
                dividerColor: AppColors.transparent,
                indicator: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: AppColors.white,
                ),

                indicatorSize: TabBarIndicatorSize.tab,
                unselectedLabelStyle:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                labelStyle:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                isScrollable: true,
                tabAlignment: TabAlignment.start,
                labelColor: AppColors.primary,
                unselectedLabelColor: Color(0xff2D3748),
                indicatorColor: AppColors.primary,
                tabs: tabs.map((tab)=>    Tab(text: tab)
               ).toList(),
              ),
            ),
          );
  }
}
//
// mon 17, tues 18, wed 19 , thurs 20, fri 21, sat 22, sun 23, mon 24, tues 25, wed 26, thurs 27, fri 28, sat 29, sun 30, mon 31
                                                                  