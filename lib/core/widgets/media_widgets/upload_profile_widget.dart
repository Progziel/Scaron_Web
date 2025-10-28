import 'package:elios_app/core/widgets/media_widgets/circular_progress_indicator_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../presentation/logic/upload_images/upload_images_cubit.dart';
import '../../../presentation/logic/upload_images/upload_images_state.dart';

import '../../styles/app_styles.dart';
import '../../styles/theme/app_color.dart';
import '../../widgets/media_widgets/show_image_widget.dart' show CustomCircularImage;



class UploadProfileWidget extends StatelessWidget {
  final VoidCallback? onTap;
  final String? path;

  const UploadProfileWidget({
    super.key,
    this.onTap,
    this.path,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UploadImageCubit, UploadImageState>(
      builder: (context, state) {
        return Center(
          child: Stack(
            children: [
              InkWell(
                onTap: onTap,
                child: Stack(
                  children: [
                    CustomCircularImage(
                      height: 125,
                      width: 125,
                      path: state.profileImageUrl ?? path,
                      isBorder: true,
                      isProfile: true,
                      isUpload: true,
                      isViewProfile: false,
                    ),
                    CircularProgressIndicatorWidget(
                      isLoading: state.isProfileLoading,
                      progress: state.profileProgress,
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: CircleAvatar(
                        radius: 18,
                        backgroundColor: AppColors.lightGrey2,
                        child: Icon(
                          Icons.camera_alt_outlined,
                          color: AppColors.primary,
                          size: 22,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (state.profileError != null)
                Padding(
                  padding: const EdgeInsets.only(top: 130),
                  child: Text(
                    state.profileError!,
                    style: AppStyles.error(),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
