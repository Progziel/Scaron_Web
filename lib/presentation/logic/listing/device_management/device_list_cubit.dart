import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:developer' as developer;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/presentation/logic/listing/device_management/device_list_state.dart';
import 'package:elios_app/presentation/logic/reporting/device_repository.dart/device_repo.dart';
import 'package:elios_app/initializer.dart';

class DeviceListCubit extends Cubit<DeviceListState> {
  final DeviceRepository deviceRepository = DeviceRepository();

  final ScrollController scrollController = ScrollController();
  int currentPage = 1;
  int totalPages = 1;
  int pageSize = 10; // Dynamic page size
  bool hasReachedMax = false;
  bool isPageNavigation = false; // Track if user is navigating pages
  String searchQuery = '';
  DeviceListStatus selectedStatus = DeviceListStatus.total;
  String selectedDeviceType = 'ALL'; // New state for device type
  DeviceListCubit() : super(DeviceListState.initial()) {
    if (localStorage.getBearerToken().isNotEmpty) {
      fetchDevices(showLoading: true);
      fetchDeviceOverview();
      fetchDeviceChart();
      setupScrollListener();
    }
  }

  void setupScrollListener() {
    // Disabled infinite scroll - pagination is now handled by page navigation only
    // scrollController.addListener(() {
    //   if (scrollController.hasClients && !isClosed) {
    //     final position = scrollController.position;
    //     final maxScroll = position.maxScrollExtent;
    //     final currentScroll = position.pixels;
    //
    //     // Trigger when user scrolls within 300px of the bottom
    //     if (currentScroll >= maxScroll - 300) {
    //       if (!hasReachedMax && !state.isLoading && !isPageNavigation) {
    //         // Only load more on scroll if not using page navigation
    //         developer.log('Loading more devices: page $currentPage', name: 'DeviceListCubit');
    //         fetchDevices(showLoading: false);
    //       }
    //     }
    //   }
    // });
  }

  // Method to go to specific page
  void goToPage(int page) {
    if (isClosed || page < 1 || page > totalPages) return;
    currentPage = page;
    hasReachedMax = false;
    isPageNavigation = true; // Set flag for page navigation
    // Clear devices and fetch fresh data for the selected page
    emit(state.copyWith(devices: []));
    fetchDevices(showLoading: true);
  }

// Add this method to your DeviceListCubit class:
  Future<void> deleteDevice(String sn) async {
    if (isClosed) return;

    developer.log('Deleting device with SN: $sn', name: 'DeviceListCubit');

    // Show loading state
    emit(state.copyWith(isDeleting: true));

    final response = await deviceRepository.deleteDevice(sn: sn);

    if (isClosed) return;

    response.fold(
      (error) {
        developer.log('Error deleting device: $error', name: 'DeviceListCubit');
        emit(state.copyWith(
          isDeleting: false,
          errorMessage: error,
        ));
      },
      (success) {
        developer.log('Device deleted successfully', name: 'DeviceListCubit');

        // Reset pagination and refresh list
        currentPage = 1;
        hasReachedMax = false;

        emit(state.copyWith(
          isDeleting: false,
          errorMessage: null,
        ));

        // Refresh the device list
        refresh();
      },
    );
  }

  Future<void> fetchDevices({bool showLoading = true}) async {
    if (showLoading) {
      if (!isClosed) {
        emit(state.copyWith(isLoading: true));
      }
    }

    // Map status to API filter with UPPERCASE format
    String? statusFilter;
    switch (selectedStatus) {
      case DeviceListStatus.online:
        statusFilter = 'ONLINE';
        break;
      case DeviceListStatus.offline:
        statusFilter = 'OFFLINE';
        break;
      case DeviceListStatus.faults:
        statusFilter = 'FAULT';
        break;
      default:
        statusFilter = null; // Don't send status param for 'total' (ALL)
    }

    final extraQuery = {
      if (searchQuery.isNotEmpty) 'search': searchQuery,
    };
    String? typeFilter =
        selectedDeviceType == 'ALL' ? null : selectedDeviceType;

    final response = await deviceRepository.getDeviceListByType(
      status: statusFilter,
      page: currentPage,
      pageSize: pageSize,
      extraQuery: extraQuery,
      userId: localStorage.getUser()?.id,
      type: typeFilter,
    );

    response.fold(
      (error) {
        developer.log('Error fetching devices: $error',
            name: 'DeviceListCubit');
        if (!isClosed) {
          emit(state.copyWith(
            isLoading: false,
            errorMessage: error,
          ));
        }
      },
      (result) {
        final (
          totalPagesResult,
          recordsCountResult,
          onlineCountResult,
          offlineCountResult,
          faultCountResult,
          currentPageDevicesCount,
          devicesResult
        ) = result;
        totalPages = totalPagesResult;

        developer.log(
            'DeviceListCubit: Received ${devicesResult.length} devices',
            name: 'DeviceListCubit');
        developer.log(
            'DeviceListCubit: totalPages=$totalPagesResult, recordsCount=$recordsCountResult',
            name: 'DeviceListCubit');

        // Always show only current page data (no infinite scroll)
        final finalDevices = devicesResult;
        isPageNavigation = false; // Reset flag

        hasReachedMax = currentPage >= totalPages;

        if (!isClosed) {
          developer.log(
              'DeviceListCubit: Emitting state with ${finalDevices.length} devices',
              name: 'DeviceListCubit');
          emit(state.copyWith(
            devices: finalDevices,
            isLoading: false,
            errorMessage: null,
            hasReachedMax: hasReachedMax,
            totalCount: recordsCountResult,
            recordsCount: recordsCountResult,
            onlineCount: onlineCountResult,
            offlineCount: offlineCountResult,
            faultCount: faultCountResult,
            currentPage: currentPage,
            totalPages: totalPages,
          ));
          developer.log(
              'DeviceListCubit: State emitted successfully. Current state devices: ${state.devices.length}',
              name: 'DeviceListCubit');
        } else {
          developer.log('DeviceListCubit: Cubit is closed, not emitting',
              name: 'DeviceListCubit');
        }

        if (scrollController.hasClients) {
          scrollController.jumpTo(0);
        }
      },
    );
  }

  void filterByStatus(DeviceListStatus status) {
    if (isClosed) return;
    selectedStatus = status;
    currentPage = 1;
    pageSize = 10; // Reset page size
    hasReachedMax = false;
    emit(state.copyWith(
      devices: [],
      selectedStatus: status,
    ));
    fetchDevices(showLoading: true);
  }

  void search(String query) {
    if (isClosed) return;
    searchQuery = query;
    currentPage = 1;
    pageSize = 10; // Reset page size
    hasReachedMax = false;
    emit(state.copyWith(devices: []));
    fetchDevices(showLoading: true);
  }

  void refresh() {
    if (isClosed) return;
    currentPage = 1;
    pageSize = 10; // Reset page size
    hasReachedMax = false;
    emit(state.copyWith(devices: []));
    fetchDevices(showLoading: true);
  }

  void filterByDeviceType(String deviceType) {
    if (isClosed) return;
    selectedDeviceType = deviceType;
    currentPage = 1;
    pageSize = 10; // Reset page size
    hasReachedMax = false;
    emit(state.copyWith(devices: []));
    fetchDevices(showLoading: true);
  }

  // Fetch device overview data
  Future<void> fetchDeviceOverview() async {
    if (isClosed) return;

    emit(state.copyWith(isLoadingOverview: true));

    final response = await deviceRepository.getDeviceOverview(
      userId: localStorage.getUser()?.id,
    );

    if (isClosed) return;

    response.fold(
      (error) {
        developer.log('Error fetching device overview: $error',
            name: 'DeviceListCubit');
        if (!isClosed) {
          emit(state.copyWith(
            isLoadingOverview: false,
            errorMessage: error,
          ));
        }
      },
      (overview) {
        developer.log('Device overview fetched successfully',
            name: 'DeviceListCubit');
        if (!isClosed) {
          emit(state.copyWith(
            isLoadingOverview: false,
            deviceOverview: overview,
            errorMessage: null,
          ));
        }
      },
    );
  }

  // Refresh device overview
  void refreshOverview() {
    fetchDeviceOverview();
  }

  // Fetch device chart data
  Future<void> fetchDeviceChart() async {
    if (isClosed) return;

    emit(state.copyWith(isLoadingChart: true));

    final response = await deviceRepository.getDeviceMonthlyChart(
      userId: localStorage.getUser()?.id,
    );

    if (isClosed) return;

    response.fold(
      (error) {
        developer.log('Error fetching device chart: $error',
            name: 'DeviceListCubit');
        if (!isClosed) {
          emit(state.copyWith(
            isLoadingChart: false,
            errorMessage: error,
          ));
        }
      },
      (chartData) {
        developer.log('Device chart fetched successfully',
            name: 'DeviceListCubit');
        if (!isClosed) {
          emit(state.copyWith(
            isLoadingChart: false,
            deviceChart: chartData,
            errorMessage: null,
          ));
        }
      },
    );
  }

  // Refresh device chart
  void refreshChart() {
    fetchDeviceChart();
  }

  @override
  Future<void> close() {
    scrollController.dispose();
    return super.close();
  }
}
