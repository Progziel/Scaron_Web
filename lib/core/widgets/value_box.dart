import 'package:elios_app/core/styles/app_styles.dart';
import 'package:elios_app/core/utils/spaces_util.dart';
import 'package:elios_app/core/widgets/elios_common_card.dart';
import 'package:elios_app/core/widgets/elios_png_asset.dart';
import 'package:flutter/material.dart';

import '../styles/theme/app_color.dart';

class ValueBox extends StatelessWidget {
  const ValueBox({
    super.key,
    required this.image,
     this.scale,
    required this.title,
    required this.value,
  });
  final String title;
  final double? scale;
  final String value;
  final String image;
  @override
  Widget build(BuildContext context) {
    return EliosCommonCard(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppStyles.heading2()
              ),
              SpaceH20(),
              Text(
                value,
                style: AppStyles.heading( 
               
                 color: AppColors.primary,),
                 overflow: TextOverflow.ellipsis,
                 maxLines: 1,
                
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: EliosPngAsset(
              image: image,
              color: AppColors.primary,
              scale:scale ?? 1.3,
            ),
          ),
        ],
      ),
    );
  }
}
