import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class EliosSvgAsset extends StatelessWidget {
  const EliosSvgAsset({
    super.key,
    required this.image,
    this.color,
    this.height,
    this.width,
    this.fit,
  });
  final String image;
  final Color? color;
  final double? height;
  final double? width;
  final BoxFit? fit;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      image,
      height: height,
      width: width,
      fit: fit ?? BoxFit.cover,
      colorFilter:
          color != null ? ColorFilter.mode(color!, BlendMode.srcIn) : null,
    );
  }
}
