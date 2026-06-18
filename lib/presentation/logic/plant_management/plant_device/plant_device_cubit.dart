import 'package:elios_app/initializer.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'dart:developer' as developer;
import '../../../../data/enums/device_enums.dart';
import '../../../../data/models/device_model/device_view_model.dart';
import '../../reporting/device_repository.dart/device_repo.dart';
import 'plant_device_state.dart';

class PlantDeviceCubit extends Cubit<PlantDeviceState> {
  final DeviceRepository deviceRepository = sl<DeviceRepository>();
  final String autoId;
  final String email;

  PlantDeviceCubit({required this.autoId, required this.email})
      : super(PlantDeviceState.empty()) {
    _initialize();
  }
  void _initialize() {
    updateSelectedTab(0); // Default to first tab (INVERTER)
  }

  void loadDevices() {
    updateSelectedTab(0);
  }

  // Load devices by type
  Future<void> getDeviceListByType(String type) async {
    developer.log('Fetching devices for type: $type', name: 'PlantDeviceCubit');
    emit(state.copyWith(isLoading: true, errorMessage: null, deviceType: type));
    final response = await deviceRepository.getDeviceListOfPlant(
      plantId: autoId,
      email: email,
      type: type,
    );
    response.fold(
      (error) {
        developer.log('Error fetching devices: $error',
            name: 'PlantDeviceCubit');
        emit(
          state.copyWith(isLoading: false, devices: [], errorMessage: error),
        );
      },
      (devices) {
        developer.log('Fetched ${devices.length} devices',
            name: 'PlantDeviceCubit');
        emit(
          state.copyWith(
            isLoading: false,
            devices: devices,
            errorMessage: null,
          ),
        );
      },
    );
  }

  void updateSelectedTab(int index) {
    emit(state.copyWith(selectedTabIndex: index));
    // Load devices based on tab index
    String deviceType = '';
    switch (index) {
      case 0:
        deviceType = 'INVERTER';
        break;
      case 1:
        deviceType = 'BATTERY';
        break;
      case 2:
        // For "All" tab, you might want to load all devices
        // You can either call both types or have a separate endpoint
        deviceType = 'ALL';
        break;
    }
    if (deviceType.isNotEmpty && deviceType != 'ALL') {
      getDeviceListByType(deviceType);
    } else if (deviceType == 'ALL') {
      // Load all devices - you might need to call the API without type parameter
      // or merge INVERTER and BATTERY results
      _loadAllDevices();
    }
  }

  Future<void> _loadAllDevices() async {
    emit(state.copyWith(isLoading: true, errorMessage: null));
    // Fetch both inverter and battery devices
    final inverterResponse = await deviceRepository.getDeviceListOfPlant(
      plantId: autoId,
      email: email,
      type: 'INVERTER',
    );
    final batteryResponse = await deviceRepository.getDeviceListOfPlant(
      plantId: autoId,
      email: email,
      type: 'BATTERY',
    );
    List<DeviceViewModel> allDevices = [];
    inverterResponse.fold(
      (error) => developer.log('Error fetching inverters: $error'),
      (devices) => allDevices.addAll(devices),
    );
    batteryResponse.fold(
      (error) => developer.log('Error fetching batteries: $error'),
      (devices) => allDevices.addAll(devices),
    );
    emit(
      state.copyWith(isLoading: false, devices: allDevices, deviceType: 'ALL'),
    );
  }

  void updateSelectedStatus(DeviceListStatus status) {
    emit(state.copyWith(selectedStatus: status));
  }

  void updateSearchQuery(String query) {
    emit(state.copyWith(searchQuery: query));
  }

  // Get filtered devices based on status and search query
  // List<DeviceViewModel> getFilteredDevices() {
  //   final devices = state.devices ?? [];
  //   // Filter by status
  //   List<DeviceViewModel> filteredDevices = devices;
  //   switch (state.selectedStatus) {
  //     case DeviceListStatus.online:
  //       filteredDevices = devices.where((d) => d.status?.toLowerCase() == 'online').toList();
  //       break;
  //     case DeviceListStatus.offline:
  //       filteredDevices = devices.where((d) => d.status?.toLowerCase() == 'offline').toList();
  //       break;
  //     case DeviceListStatus.fault:
  //       filteredDevices = devices.where((d) => d.status?.toLowerCase() == 'fault').toList();
  //       break;
  //     case DeviceListStatus.total:
  //     default:
  //       filteredDevices = devices;
  //   }
  //   // // Filter by search query
  //   // if (state.searchQuery != null && state.searchQuery!.isNotEmpty) {
  //   //   final query = state.searchQuery!.toLowerCase();
  //   //   filteredDevices = filteredDevices.where((device) {
  //   //     return (device.autoId?.toLowerCase().contains(query) ?? false) ||
  //   //            (device.goodsName?.toLowerCase().contains(query) ?? false) ||
  //   //            (device.modelName?.toLowerCase().contains(query) ?? false);
  //   //   }).toList();
  //   // }
  //   return filteredDevices;
  // }
  void loadDeviceOverviewData(String deviceId) {
    emit(state.copyWith(isLoading: true, selectedDeviceId: deviceId));
    final devices = state.devices ?? [];
    final device = devices.firstWhere(
      (d) => d.autoId == deviceId,
      orElse: () => DeviceViewModel(),
    );
    if (device.autoId != null) {
      final deviceInfo = {
        'deviceSN': device.autoId ?? '-',
        'deviceType': device.goodsName ?? '-',
        'deviceModel': device.modelName ?? '-',
        'status': device.status ?? '-',
        'currentPower': device.currentPower ?? 0,
        'todayYield': device.todayYield ?? 0,
        'totalYield': device.totalYield ?? 0,
        'generationTime': device.generationTime ?? 0,
        'dataTime': device.dataTime?.toString() ?? '-',
      };
      final chartData = _generateChartData();
      final operatingData = {
        'currentPower': (device.currentPower ?? 0) / 1000.0, // Convert to kW
        'todayYield': (device.todayYield ?? ''),
        'totalYield': (device.totalYield ?? ''),
        'chartData': chartData,
      };
      emit(
        state.copyWith(
          isLoading: false,
          deviceInfo: deviceInfo,
          operatingData: operatingData,
          errorMessage: null,
        ),
      );
    } else {
      emit(state.copyWith(isLoading: false, errorMessage: 'Device not found'));
    }
  }

  List<ChartData> _generateChartData() {
    return [
      ChartData(
        time: '02:00',
        pv: 0.0,
        grid: 2.5,
        load: 1.8,
        generation: 0.0,
        battery: 0.0,
      ),
      ChartData(
        time: '04:00',
        pv: 0.2,
        grid: 2.8,
        load: 2.1,
        generation: 0.0,
        battery: 0.0,
      ),
      ChartData(
        time: '06:00',
        pv: 1.5,
        grid: 3.2,
        load: 2.8,
        generation: 0.5,
        battery: 0.0,
      ),
      ChartData(
        time: '08:00',
        pv: 4.2,
        grid: 4.1,
        load: 3.5,
        generation: 2.1,
        battery: 0.0,
      ),
      ChartData(
        time: '10:00',
        pv: 6.8,
        grid: 2.3,
        load: 4.2,
        generation: 4.8,
        battery: 0.0,
      ),
      ChartData(
        time: '12:00',
        pv: 8.2,
        grid: 1.1,
        load: 5.1,
        generation: 6.2,
        battery: 0.0,
      ),
    ];
  }
}

// Chart Data Model
class ChartData {
  final String time;
  final double pv;
  final double grid;
  final double load;
  final double generation;
  final double battery;
  ChartData({
    required this.time,
    required this.pv,
    required this.grid,
    required this.load,
    required this.generation,
    required this.battery,
  });
}
