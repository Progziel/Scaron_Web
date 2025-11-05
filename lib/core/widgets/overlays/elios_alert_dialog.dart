import 'package:elios_app/core/styles/app_styles.dart';
import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/widgets/custom_button.dart';
import 'package:elios_app/core/widgets/elios_container_layout.dart';
import 'package:elios_app/core/widgets/elios_png_asset.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class EliosAlertDialog extends StatelessWidget {
  const EliosAlertDialog({
    super.key,
    required this.asset,
    required this.title,
    this.subTitle,
    required this.buttonText,
    required this.onTap,
  });
  final String asset;
  final String title;
  final String? subTitle;
  final String buttonText;
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: SizedBox(
        width: 400,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: 400),
          child: EliosContainerLayout(
              child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 36),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                EliosPngAsset(image: asset),
                Gap(10),
                Text(
                  title,
                  style: AppStyles.subHeading(color: AppColors.textBlack),
                  textAlign: TextAlign.center,
                ),
                Gap(10),
                if (subTitle != null) ...[
                  Text(
                    subTitle!,
                    style: AppStyles.body2(),
                    textAlign: TextAlign.center,
                  ),
                  Gap(10),
                ],
                Gap(30),
                CustomButton(
                  height: 50,
                  title: buttonText,
                  backgroundColor: AppColors.primary,
                  borderRadius: 10,
                  onTap: onTap,
                ),
                Gap(10),
              ],
            ),
          )),
        ),
      ),
    );
  }
}
