
import '../../../../data/enums/device_enums.dart';
import '../../../../data/models/device_model/device_view_model.dart';

class PlantDeviceState {
  final bool isLoading;
  final bool isSaving;
  final bool isDeleting; // Added
  final List<DeviceViewModel>? devices;
  final Map<String, List<DeviceViewModel>> devicesByType;
  final String? deviceType;
  final bool? buttonenable;
  final Map<String, dynamic>? configuration;
  final String? errorMessage;
  final String? successMessage;
  final int selectedTabIndex;
  final DeviceListStatus selectedStatus;
  final String? searchQuery;
  final Map<String, dynamic>? deviceInfo;
  final Map<String, dynamic>? operatingData;
  final String? selectedDeviceId;

  PlantDeviceState({
    this.isLoading = false,
    this.buttonenable = false,
    this.isSaving = false,
    this.isDeleting = false, // Added
    this.devices,
    this.devicesByType = const {},
    this.deviceType,
    this.configuration,
    this.errorMessage,
    this.successMessage,
    this.selectedTabIndex = 0,
    this.selectedStatus = DeviceListStatus.total,
    this.searchQuery = '',
    this.deviceInfo,
    this.operatingData,
    this.selectedDeviceId,
  });

  factory PlantDeviceState.empty() => PlantDeviceState(
    devicesByType: {},
  );

  PlantDeviceState copyWith({
    bool? isLoading,
    bool? isSaving,
    bool? isDeleting, // Added
    List<DeviceViewModel>? devices,
    Map<String, List<DeviceViewModel>>? devicesByType,
    String? deviceType,
    bool? buttonenable,
    Map<String, dynamic>? configuration,
    String? errorMessage,
    String? successMessage,
    int? selectedTabIndex,
    DeviceListStatus? selectedStatus,
    String? searchQuery,
    Map<String, dynamic>? deviceInfo,
    Map<String, dynamic>? operatingData,
    String? selectedDeviceId,
    bool clearError = false, // Added
    bool clearSuccess = false, // Added
  }) {
    return PlantDeviceState(
      isLoading: isLoading ?? this.isLoading,
      isSaving: isSaving ?? this.isSaving,
      isDeleting: isDeleting ?? this.isDeleting, // Added
      devices: devices ?? this.devices,
      devicesByType: devicesByType ?? this.devicesByType,
      deviceType: deviceType ?? this.deviceType,
      buttonenable: buttonenable ?? this.buttonenable,
      configuration: configuration ?? this.configuration,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      successMessage: clearSuccess ? null : (successMessage ?? this.successMessage),
      selectedTabIndex: selectedTabIndex ?? this.selectedTabIndex,
      selectedStatus: selectedStatus ?? this.selectedStatus,
      searchQuery: searchQuery ?? this.searchQuery,
      deviceInfo: deviceInfo ?? this.deviceInfo,
      operatingData: operatingData ?? this.operatingData,
      selectedDeviceId: selectedDeviceId ?? this.selectedDeviceId,
    );
  }

  @override
  String toString() {
    return 'PlantDeviceState('
        'isLoading: $isLoading, '
        'isSaving: $isSaving, '
        'isDeleting: $isDeleting, '
        'devicesCount: ${devices?.length ?? 0}, '
        'selectedStatus: $selectedStatus, '
        'hasError: ${errorMessage != null}, '
        'hasSuccess: ${successMessage != null}'
        ')';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
  
    return other is PlantDeviceState &&
      other.isLoading == isLoading &&
      other.isSaving == isSaving &&
      other.isDeleting == isDeleting &&
      other.deviceType == deviceType &&
      other.buttonenable == buttonenable &&
      other.selectedTabIndex == selectedTabIndex &&
      other.selectedStatus == selectedStatus &&
      other.searchQuery == searchQuery &&
      other.selectedDeviceId == selectedDeviceId;
  }

  @override
  int get hashCode {
    return isLoading.hashCode ^
      isSaving.hashCode ^
      isDeleting.hashCode ^
      deviceType.hashCode ^
      buttonenable.hashCode ^
      selectedTabIndex.hashCode ^
      selectedStatus.hashCode ^
      searchQuery.hashCode ^
      selectedDeviceId.hashCode;
  }

  // Convenience getters
  bool get hasError => errorMessage != null;
  bool get hasSuccess => successMessage != null;
  bool get hasDevices => devices != null && devices!.isNotEmpty;
  bool get isProcessing => isLoading || isSaving || isDeleting;
}