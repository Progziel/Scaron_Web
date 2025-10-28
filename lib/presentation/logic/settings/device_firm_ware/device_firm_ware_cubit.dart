// logic/settings/device_firm_ware/device_firm_ware_cubit.dart
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/utils.dart';
import '../../../../data/models/firm_ware_model.dart/firm_ware_model.dart';
import '../../../../data/repositories/image_repository/file_repo.dart';
import '../../../../data/repositories/firm_ware_repository/firm_ware_repository.dart';
import 'device_firm_ware_state.dart';

class FirmwareUpgradeCubit extends Cubit<FirmwareUpgradeState> {
  final FileUploadRepository _repo = FileUploadRepository();
  final FirmWareRepository firmWareRepo = FirmWareRepository();

  final titleController = TextEditingController();
  final versionController = TextEditingController();
  final releaseNotesController = TextEditingController();

  FirmwareUpgradeCubit() : super(FirmwareUpgradeState.initial());

  void selectDeviceType(String type) => emit(state.copyWith(
        firmWareModel: state.firmWareModel.copyWith(type: type),
        errorMessage: null,
      ));

  void updateTitle(String t) => emit(state.copyWith(
        firmWareModel: state.firmWareModel.copyWith(title: t),
        errorMessage: null,
      ));

  void updateVersion(String v) => emit(state.copyWith(
        firmWareModel: state.firmWareModel.copyWith(version: v),
        errorMessage: null,
      ));

  void updateReleaseNotes(String n) => emit(state.copyWith(
        firmWareModel: state.firmWareModel.copyWith(releaseNotes: n),
        errorMessage: null,
      ));

  Future<void> updateFile(
    BuildContext context, {
    required Uint8List? bytes,
    required String? fileName,
  }) async {
    if (bytes == null || fileName == null) {
      _clearFile();
      return;
    }

    emit(state.copyWith(
      selectedBytes: bytes,
      selectedFileName: fileName,
      isUploading: true,
      uploadProgress: '0',
      errorMessage: null,
    ));

    _repo.progressStream.listen((p) => emit(state.copyWith(uploadProgress: p)));

    try {
      final urls = await _repo.uploadFiles(files: [bytes], fileNames: [fileName]);
      final url = urls.isNotEmpty ? urls.first : null;

      emit(state.copyWith(
        uploadedFileUrl: url,
        firmWareModel: state.firmWareModel.copyWith(file: url),
        isUploading: false,
      ));
    } catch (e) {
      _clearFile();
      emit(state.copyWith(
        isUploading: false,
        errorMessage: 'Failed to upload file: $e',
      ));
      showCustomSnackbar(
        context: context,
        message: 'Failed to upload file: $e',
        type: SnackbarType.error,
      );
    }
  }

  void _clearFile() => emit(state.copyWith(
        selectedBytes: null,
        selectedFileName: null,
        uploadedFileUrl: null,
        firmWareModel: state.firmWareModel.copyWith(file: null),
        isUploading: false,
        uploadProgress: '0',
      ));

  Future<void> submit(BuildContext context) async {
    final err = _validate();
    if (err != null) {
      showCustomSnackbar(context: context, message: err, type: SnackbarType.error);
      return;
    }

    emit(state.copyWith(isSubmitting: true, errorMessage: null));

    try {
      final result = await firmWareRepo.uploadFirmware(firmWareModel: state.firmWareModel);
      result.fold(
        (failure) {
          emit(state.copyWith(isSubmitting: false, errorMessage: failure));
          showCustomSnackbar(context: context, message: failure, type: SnackbarType.error);
        },
        (_) {
          showCustomSnackbar(
            context: context,
            message: 'Firmware upgrade submitted successfully',
            type: SnackbarType.success,
          );
          reset();
        },
      );
    } catch (e) {
      emit(state.copyWith(isSubmitting: false, errorMessage: 'Failed to submit: $e'));
    }
  }

  String? _validate() {
    if (state.firmWareModel.type?.isEmpty ?? true) return 'Please select device type';
    if (state.firmWareModel.title?.isEmpty ?? true) return 'Please enter firmware title';
    if (state.firmWareModel.version?.isEmpty ?? true) return 'Please enter firmware version';
    if (state.firmWareModel.file == null) return 'Please upload a file';
    if (state.firmWareModel.releaseNotes?.isEmpty ?? true) return 'Please enter release notes';
    return null;
  }

  void reset() {
    titleController.clear();
    versionController.clear();
    releaseNotesController.clear();
    emit(FirmwareUpgradeState.initial());
  }

  @override
  Future<void> close() {
    _repo.dispose();
    return super.close();
  }
}