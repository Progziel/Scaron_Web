import 'package:elios_app/core/styles/app_styles.dart';
import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/widgets/app_indicator.dart';
import 'package:flutter/material.dart';


class EliosButton extends StatelessWidget {
  final String title;
  final Color? backgroundColor;
  final Color? borderColor;
  final double? borderRadius;
  final VoidCallback? onTap;
  final double? width;
  final double? height;
  final Color? textColor;
  final double? textSize;
  final bool isLoading;
  final Widget? trailing;

  const EliosButton({
    super.key,
    this.trailing,
    this.borderRadius,
    this.isLoading = false,
    required this.title,
    this.backgroundColor,
    this.borderColor,
    this.onTap,
    this.width,
    this.height,
    this.textColor,
    this.textSize,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: width ?? double.maxFinite,
        height: height ?? 50,
        // padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        decoration: BoxDecoration(
          color: backgroundColor ?? Colors.transparent,
          border: Border.all(
            color: borderColor ?? Colors.transparent,
            width: 1.5,
          ),
          borderRadius: BorderRadius.circular(borderRadius ?? 40),
        ),
        child: Center(
          child: isLoading
            ? const AppIndicator(isPrimary: false,)
      
      
              : trailing != null
              ? Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [mainChild, const SizedBox(width: 10), trailing!],
                )
              : mainChild,
        ),
      ),
    );
  }

  Widget get mainChild => Text(
    title,
    textAlign: TextAlign.center,
    style: AppStyles.body(
      color:
          textColor ??
          (backgroundColor != null
              ? AppColors.white
              : borderColor ?? AppColors.black),
      fontWeight: FontWeight.w600,
      fontSize: textSize ?? 16
    ),
  );
}




