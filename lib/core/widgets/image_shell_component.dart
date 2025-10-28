import 'package:flutter/material.dart';
import 'elios_png_asset.dart';

class ImageShellComponent extends StatelessWidget {
  const ImageShellComponent({
    super.key,
    required this.image,
    this.onTap,
  });
  final String image;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: Colors.grey.withValues(alpha: 0.5),
          ),
        ),
        child: EliosPngAsset(image: image),
      ),
    );
  }
}
