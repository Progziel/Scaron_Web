import 'package:flutter/material.dart';

class EliosPngAsset extends StatelessWidget {
  const EliosPngAsset({
    super.key,
    required this.image,
    this.color,
    this.height,
    this.width,
    this.scale,
    this.fit,
  });
  final String image;
  final Color? color;
  final double? height;
  final double? width;
  final double? scale;
  final BoxFit? fit;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      image,
      height: height,
      width: width,
      scale: scale,
      fit: fit ?? BoxFit.cover,
      color: color,
    );
  }
}
