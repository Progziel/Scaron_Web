import 'dart:typed_data';

enum UploadType { profile, single, multi }

class MediaFileModel {
  final String path;
  final bool isNetwork;

  MediaFileModel({
    required this.path,
    this.isNetwork = false,
  });
}

class UploadImageState {
   String? profileImagePath;
   String? profileImageUrl;
  final Uint8List? profileImageBytes;
   String? singleImagePath;
   String? singleImageUrl;
  final Uint8List? singleImageBytes;
   List<MediaFileModel> mediaFiles;
   List<String> mediaFilesUrls;
  final List<Uint8List>? mediaFileBytes;
  final bool isProfileLoading;
  final bool isSingleImageLoading;
  final bool isMediaLoading;
  final String profileProgress;
  final String singleImageProgress;
  final String mediaProgress;
  final String? profileError;
  final String? singleImageError;
  final String? mediaError;

  UploadImageState({
    this.profileImagePath,
    this.profileImageUrl,
    this.profileImageBytes,
    this.singleImagePath,
    this.singleImageUrl,
    this.singleImageBytes,
    required this.mediaFiles,
    required this.mediaFilesUrls,
    this.mediaFileBytes,
    required this.isProfileLoading,
    required this.isSingleImageLoading,
    required this.isMediaLoading,
    required this.profileProgress,
    required this.singleImageProgress,
    required this.mediaProgress,
    this.profileError,
    this.singleImageError,
    this.mediaError,
  });

  factory UploadImageState.initial() {
    return UploadImageState(
      profileImagePath: null,
      profileImageUrl: null,
      profileImageBytes: null,
      singleImagePath: null,
      singleImageUrl: null,
      singleImageBytes: null,
      mediaFiles: [],
      mediaFilesUrls: [],
      mediaFileBytes: [],
      isProfileLoading: false,
      isSingleImageLoading: false,
      isMediaLoading: false,
      profileProgress: '0',
      singleImageProgress: '0',
      mediaProgress: '0',
      profileError: null,
      singleImageError: null,
      mediaError: null,
    );
  }

  UploadImageState copyWith({
    String? profileImagePath,
    String? profileImageUrl,
    Uint8List? profileImageBytes,
    String? singleImagePath,
    String? singleImageUrl,
    Uint8List? singleImageBytes,
    List<MediaFileModel>? mediaFiles,
    List<String>? mediaFilesUrls,
    List<Uint8List>? mediaFileBytes,
    bool? isProfileLoading,
    bool? isSingleImageLoading,
    bool? isMediaLoading,
    String? profileProgress,
    String? singleImageProgress,
    String? mediaProgress,
    String? profileError,
    String? singleImageError,
    String? mediaError,
  }) {
    return UploadImageState(
      profileImagePath: profileImagePath ?? this.profileImagePath,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      profileImageBytes: profileImageBytes ?? this.profileImageBytes,
      singleImagePath: singleImagePath ?? this.singleImagePath,
      singleImageUrl: singleImageUrl ?? this.singleImageUrl,
      singleImageBytes: singleImageBytes ?? this.singleImageBytes,
      mediaFiles: mediaFiles ?? this.mediaFiles,
      mediaFilesUrls: mediaFilesUrls ?? this.mediaFilesUrls,
      mediaFileBytes: mediaFileBytes ?? this.mediaFileBytes,
      isProfileLoading: isProfileLoading ?? this.isProfileLoading,
      isSingleImageLoading: isSingleImageLoading ?? this.isSingleImageLoading,
      isMediaLoading: isMediaLoading ?? this.isMediaLoading,
      profileProgress: profileProgress ?? this.profileProgress,
      singleImageProgress: singleImageProgress ?? this.singleImageProgress,
      mediaProgress: mediaProgress ?? this.mediaProgress,
      profileError: profileError,
      singleImageError: singleImageError,
      mediaError: mediaError,
    );
  }
}