

import 'package:flutter/material.dart';

import '../styles/app_images.dart';
import '../styles/app_styles.dart';
import '../styles/theme/app_color.dart';
import '../translation/string_keys.dart';
import '../utils/spaces_util.dart';


class NoDataWidget extends StatelessWidget {
final void Function()? onTap;
final bool? showRefresh;
  const NoDataWidget({super.key, this.onTap, this.showRefresh = true, });

  @override
  Widget build(BuildContext context) {
    return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(AppImages.logo,scale: 1.3,),
                     SpaceH10(),
                Text(StringKeys.noDataFound, style: AppStyles.body2()),
                SpaceH10(),
                if(showRefresh == true)
                InkWell(
                  onTap: onTap,
                  child: CircleAvatar(
                  backgroundColor: AppColors.primary,
                  child: Icon(Icons.refresh_outlined,color: AppColors.white,)),
                )
              ],
            ),
          );
  }
}