
import 'package:elios_app/data/models/device_model/device_list_model.dart';

enum DeviceListStatus { total, online, offline, faults }

class DeviceListState {
  final bool isLoading;
  final bool isDeleting; // Add this
  final String? errorMessage;
  final List<Device> devices;
  final Map<DeviceListStatus, int> counts;
  final bool hasReachedMax;
  final DeviceListStatus selectedStatus;
  final String searchQuery;

  const DeviceListState({
    this.isLoading = false,
    this.isDeleting = false, // Add this
    this.errorMessage,
    this.devices = const [],
    this.counts = const {},
    this.hasReachedMax = false,
    this.selectedStatus = DeviceListStatus.total,
    this.searchQuery = '',
  });

  factory DeviceListState.initial() => const DeviceListState();

  DeviceListState copyWith({
    bool? isLoading,
    bool? isDeleting, // Add this
    String? errorMessage,
    List<Device>? devices,
    Map<DeviceListStatus, int>? counts,
    bool? hasReachedMax,
    DeviceListStatus? selectedStatus,
    String? searchQuery,
    bool clearError = false,
  }) {
    return DeviceListState(
      isLoading: isLoading ?? this.isLoading,
      isDeleting: isDeleting ?? this.isDeleting, // Add this
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      devices: devices ?? this.devices,
      counts: counts ?? this.counts,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      selectedStatus: selectedStatus ?? this.selectedStatus,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }

  @override
  String toString() {
    return 'DeviceListState(isLoading: $isLoading, isDeleting: $isDeleting, devices: ${devices.length}, hasError: ${errorMessage != null})';
  }
}
