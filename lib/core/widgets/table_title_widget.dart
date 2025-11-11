

import 'package:elios_app/core/styles/app_styles.dart';
import 'package:flutter/material.dart';

import '../styles/theme/app_color.dart';

class TableTitleWidget extends StatelessWidget {
  final String title;
  
  const TableTitleWidget({super.key, required this.title,});

  @override
  Widget build(BuildContext context) {
    return Text(title, style: AppStyles.subHeading());
  }
}

class TableSubTitleWidget extends StatelessWidget {
  final String subTitle;
  final Color? color;
  final int? maxLines;
  final TextAlign? textAlign;
  const TableSubTitleWidget({super.key, required this.subTitle, this.color, this.maxLines, this.textAlign});

  @override
  Widget build(BuildContext context) {
    return Text(subTitle, style: AppStyles.body(color: color ?? AppColors.themeTextDark,),
    maxLines: maxLines,
    textAlign: textAlign,
    overflow: TextOverflow.ellipsis,
    );
  }
}