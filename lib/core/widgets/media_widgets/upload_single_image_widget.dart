
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../presentation/logic/upload_images/upload_images_cubit.dart';
import '../../../presentation/logic/upload_images/upload_images_state.dart';

import '../../styles/app_images.dart';
import '../../styles/app_styles.dart';

import '../../styles/theme/app_color.dart';
import '../../widgets/media_widgets/show_image_widget.dart' show CustomCircularImage;
import 'progress_indicator_widget.dart' show ProgressIndicatorWidget;

class UploadSingleImageWidget extends StatelessWidget {
  final String? title;
  final VoidCallback onTap;
  final bool? isUpload;
  final String? path;

  const UploadSingleImageWidget({
    super.key,
    this.title,
    required this.onTap,

     this.path ,
     this.isUpload = true ,
    
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UploadImageCubit, UploadImageState>(
      builder: (context, state) {
        return Column(
          children: [
            InkWell(
              onTap: onTap,
              child: Container(
                height: 150,
                width: double.maxFinite,
                decoration: BoxDecoration(
                  color:  AppColors.white,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(width: 1, color: AppColors.primary),
                ),
                child: isUpload == true
                ? state.singleImageUrl != null
                    ? CustomCircularImage(
                        path:path ?? state.singleImageUrl!,
                        isBorder: false,
                        radius: 15,
                      )
                    :  Image.asset(AppImages.uploadImage) : CustomCircularImage(
                        path:path ?? state.singleImageUrl,
                        isBorder: false,
                        radius: 15,
                      ) 
              ),
            ),
            ProgressIndicatorWidget(
              isLoading: state.isSingleImageLoading,
              progress: state.singleImageProgress,
            ),
            if (state.singleImageError != null)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  state.singleImageError!,
                  style: AppStyles.error(),
                ),
              ),
          ],
        );
      },
    );
  }
}

