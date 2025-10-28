import 'package:elios_app/core/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:elios_app/core/widgets/app_indicator.dart';
import '../../../core/styles/theme/app_color.dart';
import '../../../core/styles/app_images.dart';
import '../../../core/widgets/elios_png_asset.dart';

class AuthLayout extends StatelessWidget {
  const AuthLayout({
    super.key,
    required this.child,
    required this.title,
    required this.subTitle,
    required this.buttonText,
    required this.onPressed,
    this.isLoading = false,
  });
  final Widget child;
  final String title;
  final String subTitle;
  final String buttonText;
  final void Function() onPressed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          EliosPngAsset(
            image: AppImages.authBg,
            width: double.maxFinite,
            height: double.maxFinite,
          ),
          Positioned(
            left: 20,
            top: 30,
            child: EliosPngAsset(
              image: AppImages.logo,
            ),
          ),
          Positioned(
            left: -5,
            bottom: -5,
            child: EliosPngAsset(
              image: AppImages.authDots,
            ),
          ),
          Center(
            child: Container(
              constraints: BoxConstraints(maxWidth: 500),
              margin: const EdgeInsets.only(left: 20, right: 20),
              padding: const EdgeInsets.only(bottom: 60, top: 15),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(child: EliosPngAsset(image: AppImages.logo)),
                  const SizedBox(height: 30),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          title,
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w600,
                            color: Color(0xff4A4A68),
                          ),
                          textAlign: TextAlign.center,
                        ),
                        if (subTitle.isNotEmpty) ...[
                          const SizedBox(height: 8),
                          Text(
                            subTitle,
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                              color: Color(0xff4A4A68),
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                        child,
                        const SizedBox(height: 16),
                        SizedBox(
                          height: 50,
                          child: ElevatedButton(
                            
                            onPressed: onPressed,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: context.primaryColor,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: isLoading 
                                ? AppIndicator( 
                                  size: 35,
                                  isPrimary: false,)
                                : Text(
                                    buttonText,
                                    style: TextStyle(
                                      color: AppColors.white,
                                      fontSize: 16,
                                    ),
                                  ),
                          ),
                        ),
                        const SizedBox(height: 30),
                        Text(
                          "Having trouble? Contact our support team at support@elios.com",
                          style:
                              TextStyle(color: Color(0xff969696), fontSize: 12),
                          textAlign: TextAlign.center,
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
