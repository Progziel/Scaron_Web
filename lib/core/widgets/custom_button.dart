import 'package:elios_app/core/widgets/app_indicator.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String title;
  final Color? backgroundColor;
  final Color? borderColor;
  final double? borderRadius;
  final VoidCallback? onTap;
  final double? width;
  final double? height;
  final Color? textColor;
  final bool isLoading;
  final Widget? trailing;
  final bool? isPrimaryLoader;
  final bool? isPadding;

  const CustomButton({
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
    this.isPrimaryLoader = false,
    this.isPadding = true,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: width,
        height: height ?? 60,
        padding: EdgeInsets.symmetric(
            horizontal: isPadding == true ? 20 : 0,
            vertical: isPadding == true ? 10.0 : 0.0),
        decoration: BoxDecoration(
          color: backgroundColor ?? Colors.transparent,
          border: Border.all(
            color: borderColor ?? Colors.transparent,
            width: 1.5,
          ),
          borderRadius: BorderRadius.circular(borderRadius ?? 10),
        ),
        child: Center(
            child: isLoading
                ? AppIndicator(
                    isPrimary: isPrimaryLoader,
                  )
                : trailing != null
                    ? Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Flexible(child: mainChild),
                          const SizedBox(width: 10),
                          trailing!,
                        ],
                      )
                    : Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: mainChild,
                      )),
      ),
    );
  }

  Widget get mainChild => Text(
        title,
        textAlign: TextAlign.center,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          color: textColor ??
              (backgroundColor != null
                  ? Colors.white
                  : borderColor ?? Colors.black),
          fontSize: 18,
          fontWeight: FontWeight.w500,
        ),
      );
}
