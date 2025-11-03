import 'package:elios_app/data/models/remote_settings/remote_settings_model.dart';

class RemoteSettingsState {
  final bool isLoadingMap;
  final bool isLoadingValues;
  final bool isUpdating;
  final RemoteSettingsModel? registerMap;
  final RemoteSettingsModel? currentValues;
  final String? errorMessage;
  final String? successMessage;
  final String selectedSection;
  final String? selectedSerialNumber;
  final String? selectedMemberId;

  const RemoteSettingsState({
    this.isLoadingMap = false,
    this.isLoadingValues = false,
    this.isUpdating = false,
    this.registerMap,
    this.currentValues,
    this.errorMessage,
    this.successMessage,
    this.selectedSection = 'Battery Setting',
    this.selectedSerialNumber,
    this.selectedMemberId,
  });

  factory RemoteSettingsState.initial() {
    return const RemoteSettingsState();
  }

  RemoteSettingsState copyWith({
    bool? isLoadingMap,
    bool? isLoadingValues,
    bool? isUpdating,
    RemoteSettingsModel? registerMap,
    RemoteSettingsModel? currentValues,
    String? errorMessage,
    String? successMessage,
    String? selectedSection,
    String? selectedSerialNumber,
    String? selectedMemberId,
  }) {
    return RemoteSettingsState(
      isLoadingMap: isLoadingMap ?? this.isLoadingMap,
      isLoadingValues: isLoadingValues ?? this.isLoadingValues,
      isUpdating: isUpdating ?? this.isUpdating,
      registerMap: registerMap ?? this.registerMap,
      currentValues: currentValues ?? this.currentValues,
      errorMessage: errorMessage,
      successMessage: successMessage,
      selectedSection: selectedSection ?? this.selectedSection,
      selectedSerialNumber: selectedSerialNumber ?? this.selectedSerialNumber,
      selectedMemberId: selectedMemberId ?? this.selectedMemberId,
    );
  }

  List<String> get availableSections {
    final sections = currentValues?.sectionNames ?? 
                     registerMap?.sectionNames ?? 
                     [];
    return sections;
  }

  bool get hasData => currentValues != null || registerMap != null;
  bool get isLoading => isLoadingMap || isLoadingValues || isUpdating;
}

