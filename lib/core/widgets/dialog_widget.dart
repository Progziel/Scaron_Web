import 'package:flutter/material.dart';

import '../styles/app_images.dart';
import '../styles/app_styles.dart';
import '../styles/theme/app_color.dart';
import '../utils/spaces_util.dart';
import 'custom_button.dart';

class DialogWidget extends StatelessWidget {
  final String image;
  final String title;
  final String subTitle;
  final String bnTitle;
  final Function()? pressed;
  const DialogWidget(
      {super.key,
      required this.image,
      required this.title,
      required this.subTitle,
      required this.bnTitle,
      required this.pressed});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.white,
      content: SizedBox(
        height: 350,
        width: 400,
        child: Column(
          children: [
            Align(
                alignment: AlignmentGeometry.topRight,
                child: IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: Icon(Icons.close))),
            SpaceH10(),
            Image.asset(AppImages.questionMark),
            SpaceH20(),
            Text(
              title,
              style:
                  AppStyles.heading2(fontSize: 22, color: AppColors.textBlack),
              textAlign: TextAlign.center,
            ),
            SpaceH8(),
            Text(
              subTitle,
              style: AppStyles.body(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            Spacer(),
            CustomButton(
              height: 55,
              backgroundColor: AppColors.primary,
              isPrimaryLoader: false,
              width: double.maxFinite,
              title: bnTitle,
              onTap: pressed,
            ),
            SpaceH10(),
          ],
        ),
      ),
    );
  }
}
