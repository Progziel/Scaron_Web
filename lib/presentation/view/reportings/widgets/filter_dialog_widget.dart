import 'package:flutter/material.dart';

import '../../../../core/styles/app_styles.dart';
import '../../../../core/styles/theme/app_color.dart';
import '../../../logic/reporting/reportingcubit.dart';
import '../../../logic/reporting/reportingstate.dart';

class FilterDialogWidget extends StatelessWidget {
   final ReportingState state;
   final ReportingCubit cubit;
  const FilterDialogWidget({super.key, required this.state, required this.cubit});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
        backgroundColor: AppColors.white,
        title:  Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Filter Options',style: AppStyles.body(),),
            IconButton(onPressed: (){
              Navigator.pop(context);
            }, icon: Icon(Icons.close))
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
        
            SegmentedButton<String>(
              style: ButtonStyle(
              backgroundColor: WidgetStateProperty.all(AppColors.white)
              ),
              segments:  [
                ButtonSegment(value: 'day', label: Text('Day',style: AppStyles.body(),)),
                ButtonSegment(value: 'month', label: Text('Month',style: AppStyles.body(),)),
                ButtonSegment(value: 'year', label: Text('Year',style: AppStyles.body(),)),
              ],
            
              selected: {state.selectedType},
              onSelectionChanged: (Set<String> selected) {
                cubit.selectType(selected.first);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      
      );
  }
}