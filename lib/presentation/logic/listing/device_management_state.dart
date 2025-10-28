class DeviceManagementState {
  final bool isLoading;
  final bool isSaving;
  final int selectedTabIndex;
  final String? deviceType;
  final Map<String, dynamic>? configuration;
  final String? successMessage;
  final String? errorMessage;

  const DeviceManagementState({
    this.isLoading = false,
    this.isSaving = false,
    this.selectedTabIndex = 0,
    this.deviceType,
    this.configuration,
    this.successMessage,
    this.errorMessage,
  });

  factory DeviceManagementState.initial() {
    return const DeviceManagementState();
  }

  DeviceManagementState copyWith({
    bool? isLoading,
    bool? isSaving,
    int? selectedTabIndex,
    String? deviceType,
    Map<String, dynamic>? configuration,
    String? successMessage,
    String? errorMessage,
    bool clearMessages = false,
  }) {
    return DeviceManagementState(
      isLoading: isLoading ?? this.isLoading,
      isSaving: isSaving ?? this.isSaving,
      selectedTabIndex: selectedTabIndex ?? this.selectedTabIndex,
      deviceType: deviceType ?? this.deviceType,
      configuration: configuration ?? this.configuration,
      successMessage: clearMessages ? null : (successMessage ?? this.successMessage),
      errorMessage: clearMessages ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  String toString() {
    return 'DeviceManagementState(isLoading: $isLoading, deviceType: $deviceType, hasConfiguration: ${configuration != null})';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    
    return other is DeviceManagementState &&
        other.isLoading == isLoading &&
        other.deviceType == deviceType &&
        other.configuration == configuration &&
        other.successMessage == successMessage &&
        other.errorMessage == errorMessage;
  }

  @override
  int get hashCode {
    return isLoading.hashCode ^
        deviceType.hashCode ^
        configuration.hashCode ^
        successMessage.hashCode ^
        errorMessage.hashCode;
  }
}
