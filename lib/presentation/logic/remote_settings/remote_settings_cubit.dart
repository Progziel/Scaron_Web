import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/data/repositories/remote_settings_repository/remote_settings_repository.dart';
import 'package:elios_app/presentation/logic/remote_settings/remote_settings_state.dart';
import 'package:elios_app/core/utils/app_logger_util.dart';

import '../../../data/models/remote_settings/register_field_model.dart';
import '../../../data/models/remote_settings/remote_settings_model.dart';

class RemoteSettingsCubit extends Cubit<RemoteSettingsState> {
  final RemoteSettingsRepository repository = RemoteSettingsRepository();

  RemoteSettingsCubit() : super(RemoteSettingsState.initial());

  // Fetch register map (available fields)
  Future<void> fetchRegisterMap() async {
    if (isClosed) return;

    emit(state.copyWith(isLoadingMap: true, errorMessage: null));

    final response = await repository.getRegisterMap();

    if (isClosed) return;

    response.fold(
      (error) {
        AppLogger.error('Error fetching register map: $error');
        emit(state.copyWith(
          isLoadingMap: false,
          errorMessage: error,
        ));
      },
      (data) {
        AppLogger.info('Register map fetched: ${data.totalFields} fields');
        emit(state.copyWith(
          registerMap: data,
          isLoadingMap: false,
          errorMessage: null,
        ));
      },
    );
  }

  // Fetch current values for device
  Future<void> fetchRemoteSettingsValues({
    required String serialNumber,
    required String memberId,
    String? registers,
  }) async {
    if (isClosed) return;

    emit(state.copyWith(
      isLoadingValues: true,
      errorMessage: null,
      selectedSerialNumber: serialNumber,
      selectedMemberId: memberId,
    ));

    final response = await repository.getRemoteSettingsValues(
      serialNumber: serialNumber,
      memberId: memberId,
      registers: registers,
    );

    if (isClosed) return;

    response.fold(
      (error) {
        AppLogger.error('Error fetching remote settings: $error');
        emit(state.copyWith(
          isLoadingValues: false,
          errorMessage: error,
        ));
      },
      (data) {
        AppLogger.info('Remote settings fetched: ${data.totalFields} fields');

        RemoteSettingsModel? newValues = data;

        if (registers != null &&
            registers.isNotEmpty &&
            state.currentValues != null) {
          final Map<String, List<RegisterFieldModel>> mergedSections =
              Map.from(state.currentValues!.sections);

          data.sections.forEach((sectionName, fields) {
            if (mergedSections.containsKey(sectionName)) {
              final existingFields =
                  List<RegisterFieldModel>.from(mergedSections[sectionName]!);
              for (var newField in fields) {
                final index = existingFields
                    .indexWhere((f) => f.register == newField.register);
                if (index != -1) {
                  existingFields[index] = newField;
                } else {
                  existingFields.add(newField);
                }
              }
              mergedSections[sectionName] = existingFields;
            } else {
              mergedSections[sectionName] = fields;
            }
          });

          newValues = RemoteSettingsModel(
            serial: data.serial ?? state.currentValues!.serial,
            sections: mergedSections,
          );
        }

        emit(state.copyWith(
          currentValues: newValues,
          isLoadingValues: false,
          errorMessage: null,
        ));
      },
    );
  }

  // Update register values
  Future<void> updateRemoteSettings({
    required String serialNumber,
    required String memberId,
    required Map<String, dynamic> registers,
  }) async {
    if (isClosed) return;

    emit(state.copyWith(
      isUpdating: true,
      errorMessage: null,
      successMessage: null,
    ));

    final response = await repository.setRemoteSettings(
      serialNumber: serialNumber,
      memberId: memberId,
      registers: registers,
    );

    if (isClosed) return;

    response.fold(
      (error) {
        AppLogger.error('Error updating remote settings: $error');
        emit(state.copyWith(
          isUpdating: false,
          errorMessage: error,
        ));
      },
      (success) {
        AppLogger.info('Remote settings updated successfully');
        emit(state.copyWith(
          isUpdating: false,
          successMessage: 'Settings updated successfully',
          errorMessage: null,
        ));

        // Refresh values after update
        if (state.selectedSerialNumber != null &&
            state.selectedMemberId != null) {
          fetchRemoteSettingsValues(
            serialNumber: state.selectedSerialNumber!,
            memberId: state.selectedMemberId!,
          );
        }
      },
    );
  }

  // Change selected section
  void selectSection(String sectionName) {
    if (isClosed) return;
    emit(state.copyWith(selectedSection: sectionName));
  }

  // Clear messages
  void clearMessages() {
    if (isClosed) return;
    emit(state.copyWith(
      errorMessage: null,
      successMessage: null,
    ));
  }

  // Refresh all data
  Future<void> refresh() async {
    if (state.selectedSerialNumber != null && state.selectedMemberId != null) {
      await fetchRemoteSettingsValues(
        serialNumber: state.selectedSerialNumber!,
        memberId: state.selectedMemberId!,
      );
    }
  }
}
