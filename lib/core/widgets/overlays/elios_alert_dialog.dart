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
          constraints: BoxConstraints(maxHeight: 440),
          child: EliosContainerLayout(
              child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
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
                      Flexible(
                        child: Text(
                          subTitle!,
                          style: AppStyles.body2(),
                          textAlign: TextAlign.center,
                          maxLines: 5,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Gap(10),
                    ],
                    Gap(20),
                    CustomButton(
                      height: 50,
                      title: buttonText,
                      backgroundColor: AppColors.primary,
                      borderRadius: 10,
                      onTap: onTap,
                    ),
                  ],
                ),
              ),
              // Close icon in top right corner
              Positioned(
                top: 8,
                right: 8,
                child: GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.close,
                      color: Colors.grey[700],
                      size: 20,
                    ),
                  ),
                ),
              ),
            ],
          )),
        ),
      ),
    );
  }
}
