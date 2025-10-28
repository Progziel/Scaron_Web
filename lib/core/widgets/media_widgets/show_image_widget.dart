import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'dart:typed_data';
import '../../styles/app_images.dart';
import '../../styles/theme/app_color.dart';

class CustomImageLoader extends StatelessWidget {
  final String path;
  final BoxFit? fit;
  final bool? isProfile;
  final bool? isSupport;
  final bool? isUpload;
  final Uint8List? imageBytes; 

  const CustomImageLoader({
    super.key,
    required this.path,
    this.fit,
    this.isProfile = false,
    this.isSupport = false,
    this.isUpload = false,
    this.imageBytes,
  });

  @override
  Widget build(BuildContext context) {
    if (path.isEmpty) {
      return _placeholder();
    }

    final uri = Uri.tryParse(path);

    // Network image with caching
    if (uri != null && uri.isAbsolute && (uri.scheme == 'http' || uri.scheme == 'https')) {
      return CachedNetworkImage(
        imageUrl: path,
        fit: fit ?? BoxFit.cover,
        placeholder: (context, url) =>
            Image.asset(AppImages.placeHolder, fit: fit ?? BoxFit.cover),
        errorWidget: (context, url, error) => _placeholder(),
      );
    }

    // Web: Local image using imageBytes
    if (imageBytes != null) {
      return Image.memory(
        imageBytes!,
        fit: fit ?? BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => _placeholder(),
      );
    }

    // Fallback
    return _placeholder();
  }

  Widget _placeholder() {
    return Image.asset(
      isUpload == false
          ? AppImages.placeHolder
          : isProfile == true
              ? AppImages.avatar
              : isSupport == true
                  ? AppImages.support
                  : AppImages.uploadImage,
      fit: isUpload == false ? BoxFit.cover : fit,
    );
  }
}


class CustomCircularImage extends StatelessWidget {
  final double? height;
  final double? width;
  final double? radius;
  final String? path;
  final bool isBorder;
  final Color? borderColor;
  final BoxFit? fit;
  final bool? isProfile;
  final bool? isUpload;
  final bool? isViewProfile;
  final bool? isSupport;
  final Color? bgColor;
  final Function()? onTap;

  const CustomCircularImage({
    super.key,
    this.height,
    this.width,
    this.radius,
    this.path,
    this.fit,
    this.borderColor,
    this.isProfile = false,
    this.isViewProfile = true,
    this.isSupport = false,
    this.isUpload = false,
    required this.isBorder,
    this.bgColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height ?? 45,
      width: width ?? 45,
      decoration: isBorder
          ? BoxDecoration(
              color: bgColor,
              shape: BoxShape.circle,
              border: Border.all(
                  width: 1, color: borderColor ?? AppColors.lightGrey))
          : const BoxDecoration(),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius ?? 250),
        child: CustomImageLoader(
          path: path ?? '',
          fit: fit,
          isProfile: isProfile,
          isSupport: isSupport,
          isUpload: isUpload,
       
        ),
      ),
    );
  }
}
