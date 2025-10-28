// logic/settings/device_firm_ware/device_firm_ware_state.dart
import 'dart:typed_data';
import '../../../../data/models/firm_ware_model.dart/firm_ware_model.dart';


class FirmwareUpgradeState {
  final FirmWareModel firmWareModel;
  final Uint8List? selectedBytes;
  final String? selectedFileName;
  final String? uploadedFileUrl;
  final bool isUploading;
  final String uploadProgress;
  final bool isSubmitting;
  final String? errorMessage;

  const FirmwareUpgradeState({
    required this.firmWareModel,
    this.selectedBytes,
    this.selectedFileName,
    this.uploadedFileUrl,
    this.isUploading = false,
    this.uploadProgress = '0',
    this.isSubmitting = false,
    this.errorMessage,
  });

  factory FirmwareUpgradeState.initial() => FirmwareUpgradeState(
        firmWareModel:  FirmWareModel(),
      );

  FirmwareUpgradeState copyWith({
    FirmWareModel? firmWareModel,
    Uint8List? selectedBytes,
    String? selectedFileName,
    String? uploadedFileUrl,
    bool? isUploading,
    String? uploadProgress,
    bool? isSubmitting,
    String? errorMessage,
  }) {
    return FirmwareUpgradeState(
      firmWareModel: firmWareModel ?? this.firmWareModel,
      selectedBytes: selectedBytes ?? this.selectedBytes,
      selectedFileName: selectedFileName ?? this.selectedFileName,
      uploadedFileUrl: uploadedFileUrl ?? this.uploadedFileUrl,
      isUploading: isUploading ?? this.isUploading,
      uploadProgress: uploadProgress ?? this.uploadProgress,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}