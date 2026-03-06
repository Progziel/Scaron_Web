import 'package:elios_app/presentation/logic/upload_images/upload_images_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import '../../../core/utils/app_logger_util.dart';
import '../../../core/utils/utils.dart';
import '../../../data/repositories/image_repository/image_repo.dart';
import '../../../initializer.dart';
import 'dart:typed_data';

class UploadImageCubit extends Cubit<UploadImageState> {
  final ImagePickRepository _imagePickRepository = sl<ImagePickRepository>();
  final ImagePicker _picker = ImagePicker();

  UploadImageCubit() : super(UploadImageState.initial());

  Future<void> showImagePicker({
    required BuildContext context,
    required UploadType uploadType,
    required VoidCallback onImagePicked,
  }) async {
    await _handleImagePick(
        ImageSource.gallery, context, uploadType, onImagePicked);
  }

  Future<void> _handleImagePick(
    ImageSource source,
    BuildContext context,
    UploadType uploadType,
    VoidCallback onImagePicked,
  ) async {
    try {
      List<XFile> pickedFiles = [];
      if (uploadType == UploadType.multi) {
        pickedFiles = await _picker.pickMultiImage();
      } else {
        final pickedFile = await _picker.pickImage(source: source);
        if (pickedFile != null) pickedFiles = [pickedFile];
      }

      if (pickedFiles.isNotEmpty) {
        List<String> filePaths = [];
        List<Uint8List> fileBytesList = [];

        for (var pickedFile in pickedFiles) {
          final fileBytes = await pickedFile.readAsBytes();
          final fileSizeInBytes = fileBytes.length;
          final filePath = pickedFile.name;

          final fileSizeInMB = fileSizeInBytes / (1024 * 1024);
          if (fileSizeInMB > 100) {
            emit(state.copyWith(
              profileError: uploadType == UploadType.profile
                  ? 'A file exceeds the maximum size limit of 100 MB. Size: ${fileSizeInMB.toStringAsFixed(2)} MB.'
                  : null,
              singleImageError: uploadType == UploadType.single
                  ? 'A file exceeds the maximum size limit of 100 MB. Size: ${fileSizeInMB.toStringAsFixed(2)} MB.'
                  : null,
              mediaError: uploadType == UploadType.multi
                  ? 'A file exceeds the maximum size limit of 100 MB. Size: ${fileSizeInMB.toStringAsFixed(2)} MB.'
                  : null,
            ));
            return;
          }
          filePaths.add(filePath);
          fileBytesList.add(fileBytes);
        }

        if (uploadType == UploadType.profile) {
          emit(state.copyWith(
            profileImagePath: filePaths.first,
            profileImageBytes: fileBytesList.first,
            isProfileLoading: true,
            profileProgress: '0',
            profileError: null,
          ));
        } else if (uploadType == UploadType.single) {
          emit(state.copyWith(
            singleImagePath: filePaths.first,
            singleImageBytes: fileBytesList.first,
            isSingleImageLoading: true,
            singleImageProgress: '0',
            singleImageError: null,
          ));
        } else {
          emit(state.copyWith(
            mediaFiles: [
              ...state.mediaFiles,
              ...filePaths.map((path) => MediaFileModel(path: path))
            ],
            mediaFileBytes: [...(state.mediaFileBytes ?? []), ...fileBytesList],
            isMediaLoading: true,
            mediaProgress: '0',
            mediaError: null,
          ));
        }

        _imagePickRepository.progressStream.listen((data) {
          if (uploadType == UploadType.profile) {
            emit(state.copyWith(profileProgress: data));
          } else if (uploadType == UploadType.single) {
            emit(state.copyWith(singleImageProgress: data));
          } else {
            emit(state.copyWith(mediaProgress: data));
          }
        });

        final urls = await _uploadImage(
          filePaths: filePaths,
          fileBytes: fileBytesList,
          context: context,
        );

        if (urls.isNotEmpty) {
          if (uploadType == UploadType.profile) {
            emit(state.copyWith(
              profileImageUrl: urls.first,
              isProfileLoading: false,
            ));
          } else if (uploadType == UploadType.single) {
            emit(state.copyWith(
              singleImageUrl: urls.first,
              isSingleImageLoading: false,
            ));
          } else {
            emit(state.copyWith(
              mediaFilesUrls: [...state.mediaFilesUrls, ...urls],
              isMediaLoading: false,
            ));
          }
          onImagePicked();
        } else {
          if (uploadType == UploadType.profile) {
            emit(state.copyWith(
              profileImagePath: null,
              profileImageBytes: null,
              isProfileLoading: false,
              profileError: 'Upload failed.',
            ));
          } else if (uploadType == UploadType.single) {
            emit(state.copyWith(
              singleImagePath: null,
              singleImageBytes: null,
              isSingleImageLoading: false,
              singleImageError: 'Upload failed.',
            ));
          } else {
            emit(state.copyWith(
              mediaFiles: state.mediaFiles
                  .where((f) => !filePaths.contains(f.path))
                  .toList(),
              mediaFileBytes: state.mediaFileBytes
                  ?.where((b) => !fileBytesList.contains(b))
                  .toList(),
              isMediaLoading: false,
              mediaError: 'Upload failed.',
            ));
          }
        }
      } else {
        emit(state.copyWith(
          profileError:
              uploadType == UploadType.profile ? 'No image selected.' : null,
          singleImageError:
              uploadType == UploadType.single ? 'No image selected.' : null,
          mediaError:
              uploadType == UploadType.multi ? 'No image selected.' : null,
        ));
      }
    } catch (e) {
      emit(state.copyWith(
        isProfileLoading:
            uploadType == UploadType.profile ? false : state.isProfileLoading,
        isSingleImageLoading: uploadType == UploadType.single
            ? false
            : state.isSingleImageLoading,
        isMediaLoading:
            uploadType == UploadType.multi ? false : state.isMediaLoading,
        profileError:
            uploadType == UploadType.profile ? 'Error picking image: $e' : null,
        singleImageError:
            uploadType == UploadType.single ? 'Error picking image: $e' : null,
        mediaError:
            uploadType == UploadType.multi ? 'Error picking image: $e' : null,
      ));
    }
  }

  Future<List<String>> _uploadImage({
    required List<String> filePaths,
    required List<Uint8List> fileBytes,
    required BuildContext context,
  }) async {
    try {
      final uploadedUrls = await _imagePickRepository.uploadImages(
        filePaths: filePaths,
        fileBytes: fileBytes,
      );
      return uploadedUrls;
    } catch (e) {
      showCustomSnackbar(
        context: context,
        message: e.toString(),
        type: SnackbarType.error,
      );
      return [];
    } finally {
      emit(state.copyWith(
        isProfileLoading: false,
        isSingleImageLoading: false,
        isMediaLoading: false,
      ));
    }
  }

  void removeMedia(int index) {
    emit(state.copyWith(
      mediaFiles: state.mediaFiles
          .asMap()
          .entries
          .where((entry) => entry.key != index)
          .map((entry) => entry.value)
          .toList(),
      mediaFilesUrls: state.mediaFilesUrls
          .asMap()
          .entries
          .where((entry) => entry.key != index)
          .map((entry) => entry.value)
          .toList(),
      mediaFileBytes: state.mediaFileBytes
          ?.asMap()
          .entries
          .where((entry) => entry.key != index)
          .map((entry) => entry.value)
          .toList(),
    ));
  }

  void clearSingleImage() {
    emit(state.copyWith(
      singleImagePath: null,
      singleImageUrl: null,
      singleImageBytes: null,
      singleImageError: null,
      isSingleImageLoading: false,
      singleImageProgress: '0',
    ));
  }

  void clearMedia() {
    emit(state.copyWith(
      profileImagePath: null,
      profileImageUrl: null,
      profileImageBytes: null,
      singleImagePath: null,
      singleImageUrl: null,
      singleImageBytes: null,
      mediaFiles: [],
      mediaFilesUrls: [],
      mediaFileBytes: [],
      profileError: null,
      singleImageError: null,
      mediaError: null,
    ));
  }

  void clearAllImages() {
    emit(UploadImageState.initial());
  }

  void setInitialImages(
      {String? singleImageUrl, List<String>? mediaFilesUrls}) {
    emit(state.copyWith(
      singleImageUrl: singleImageUrl,
      mediaFilesUrls: mediaFilesUrls ?? [],
      profileImageUrl: singleImageUrl,
    ));
    AppLogger.info(
        'Set initial images: single=$singleImageUrl, media=$mediaFilesUrls');
  }
}
