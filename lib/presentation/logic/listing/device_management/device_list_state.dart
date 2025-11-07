
import 'package:elios_app/data/models/device_model/device_list_model.dart';
import 'package:elios_app/data/models/device_model/device_overview_model.dart';
import 'package:elios_app/data/models/device_model/device_chart_model.dart';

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
  final DeviceOverviewModel? deviceOverview;
  final bool isLoadingOverview;
  final DeviceChartModel? deviceChart;
  final bool isLoadingChart;
  final int totalCount;
  final int recordsCount;
  final int onlineCount;
  final int offlineCount;
  final int faultCount;
  final int currentPage;
  final int totalPages;

  const DeviceListState({
    this.isLoading = false,
    this.isDeleting = false, // Add this
    this.errorMessage,
    this.devices = const [],
    this.counts = const {},
    this.hasReachedMax = false,
    this.selectedStatus = DeviceListStatus.total,
    this.searchQuery = '',
    this.deviceOverview,
    this.isLoadingOverview = false,
    this.deviceChart,
    this.isLoadingChart = false,
    this.totalCount = 0,
    this.recordsCount = 0,
    this.onlineCount = 0,
    this.offlineCount = 0,
    this.faultCount = 0,
    this.currentPage = 1,
    this.totalPages = 1,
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
    DeviceOverviewModel? deviceOverview,
    bool? isLoadingOverview,
    DeviceChartModel? deviceChart,
    bool? isLoadingChart,
    int? totalCount,
    int? recordsCount,
    int? onlineCount,
    int? offlineCount,
    int? faultCount,
    int? currentPage,
    int? totalPages,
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
      deviceOverview: deviceOverview ?? this.deviceOverview,
      isLoadingOverview: isLoadingOverview ?? this.isLoadingOverview,
      deviceChart: deviceChart ?? this.deviceChart,
      isLoadingChart: isLoadingChart ?? this.isLoadingChart,
      totalCount: totalCount ?? this.totalCount,
      recordsCount: recordsCount ?? this.recordsCount,
      onlineCount: onlineCount ?? this.onlineCount,
      offlineCount: offlineCount ?? this.offlineCount,
      faultCount: faultCount ?? this.faultCount,
      currentPage: currentPage ?? this.currentPage,
      totalPages: totalPages ?? this.totalPages,
    );
  }

  @override
  String toString() {
    return 'DeviceListState(isLoading: $isLoading, isDeleting: $isDeleting, devices: ${devices.length}, hasError: ${errorMessage != null})';
  }
}
