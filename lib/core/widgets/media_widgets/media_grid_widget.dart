import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/core/utils/spaces_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../presentation/logic/upload_images/upload_images_cubit.dart';
import '../../../presentation/logic/upload_images/upload_images_state.dart';

import '../../styles/app_styles.dart';
import '../../styles/theme/app_color.dart';
import '../../widgets/media_widgets/show_image_widget.dart' show CustomCircularImage;
import 'progress_indicator_widget.dart' show ProgressIndicatorWidget;
import 'package:elios_app/core/utils/app_logger_util.dart';

class MediaPickerGrid extends StatelessWidget {
  final bool isUser;
  final bool showRemoveBn;
  final Function(int index)? onRemovePressed;
  final VoidCallback? onImagePicked;
  final List<String>? mediaUrls; // Added to accept network URLs

  const MediaPickerGrid({
    super.key,
    this.isUser = false,
    this.showRemoveBn = true,
    this.onRemovePressed,
    this.onImagePicked,
    this.mediaUrls,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UploadImageCubit, UploadImageState>(
      builder: (context, state) {
        final cubit = context.read<UploadImageCubit>();
        final files = state.mediaFiles;
        // Use provided mediaUrls or fall back to state.mediaFilesUrls
        final urls = mediaUrls ?? state.mediaFilesUrls;
        
        AppLogger.info(
          'MediaPickerGrid: files=${files.length}, urls=${urls.length}',
        
        );

        return SizedBox(
    
          width: 800,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(StringKeys.installationImages,style: AppStyles.body(),),
              SpaceH10(),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: urls.length + (isUser ? 0 : 1),
                gridDelegate:  SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                 childAspectRatio: 1/0.5
            
                ),
                itemBuilder: (_, index) {
                  if (!isUser && index == urls.length) {
                    return InkWell(
                      onTap: () => cubit.showImagePicker(
                        context: context,
                        uploadType: UploadType.multi,
                        onImagePicked: onImagePicked ?? () {},
                      ),
                      child: Container(
                          //  height: 140,
                          // width: double.maxFinite,
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.primary),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          Icons.add,
                          color: AppColors.primary,
                          size: 40,
                        ),
                      ),
                    );
                  }
              
                  // Use URLs for display
                  final url = urls[index];
                  AppLogger.info('Rendering image: $url, index=$index',);
              
                  return Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: CustomCircularImage(
                          isBorder: false,
                          height: 140,
                          width: double.maxFinite,
                          radius: 0,
                          path: url,
                        ),
                      ),
                      if (!isUser && showRemoveBn)
                        Positioned(
                          top: 0,
                          right: 0,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: GestureDetector(
                              onTap: () {
                                if (onRemovePressed != null) {
                                  onRemovePressed!(index);
                                } else {
                                  cubit.removeMedia(index);
                                }
                              },
                              child: Container(
                                decoration: const BoxDecoration(
                                  color: Colors.black45,
                                  shape: BoxShape.circle,
                                ),
                                padding: const EdgeInsets.all(4),
                                child: const Icon(
                                  Icons.close,
                                  color: Colors.white,
                                  size: 18,
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  );
                },
              ),
              if (!isUser)
                ProgressIndicatorWidget(
                  isLoading: state.isMediaLoading,
                  progress: state.mediaProgress,
                ),
              if (!isUser && state.mediaError != null)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    state.mediaError!,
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