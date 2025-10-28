import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/presentation/logic/listing/device_management_state.dart';

class DeviceManagementCubit extends Cubit<DeviceManagementState> {
  DeviceManagementCubit() : super(DeviceManagementState.initial());

  void loadConfiguration(String deviceType) {
    emit(state.copyWith(isLoading: true));
    
    // Simulate API call delay
    Future.delayed(const Duration(seconds: 1), () {
      // Static configuration data based on device type
      Map<String, dynamic> configuration = _getStaticConfiguration(deviceType);
      
      emit(state.copyWith(
        isLoading: false,
        deviceType: deviceType,
        configuration: configuration,
      ));
    });
  }

  Map<String, dynamic> _getStaticConfiguration(String deviceType) {
    switch (deviceType.toLowerCase()) {
      case 'inverter':
        return {
          'deviceType': 'inverter',
          'model': 'Soliv Pro 5000',
          'serialNumber': 'INV-001-2024',
          'status': 'Online',
          'power': '5000W',
          'voltage': '240V',
          'frequency': '50Hz',
          'temperature': '45°C',
          'efficiency': '96.5%',
          'settings': {
            'gridTie': true,
            'batteryBackup': true,
            'solarPriority': true,
            'maxPower': 5000,
            'voltageRange': '180-280V',
            'frequencyRange': '47-53Hz',
          }
        };
      case 'battery':
        return {
          'deviceType': 'battery',
          'model': 'PowerWall 10kWh',
          'serialNumber': 'BAT-001-2024',
          'status': 'Online',
          'capacity': '10kWh',
          'voltage': '48V',
          'current': '208A',
          'temperature': '25°C',
          'soc': '85%',
          'settings': {
            'maxChargePower': 5000,
            'maxDischargePower': 5000,
            'voltageRange': '40-58V',
            'temperatureRange': '0-45°C',
            'cycleCount': 150,
            'health': 'Excellent',
          }
        };
      default:
        return {
          'deviceType': 'unknown',
          'model': 'Unknown Model',
          'serialNumber': 'UNK-001-2024',
          'status': 'Offline',
          'error': 'Device type not supported',
        };
    }
  }

  void updateConfiguration(String key, dynamic value) {
    if (state.configuration != null) {
      final updatedConfig = Map<String, dynamic>.from(state.configuration!);
      if (updatedConfig['settings'] != null) {
        updatedConfig['settings'][key] = value;
      } else {
        updatedConfig['settings'] = {key: value};
      }
      
      emit(state.copyWith(configuration: updatedConfig));
    }
  }

  void selectTab(int tabIndex) {
    emit(state.copyWith(selectedTabIndex: tabIndex));
  }

  void saveConfiguration() {
    emit(state.copyWith(isSaving: true));
    
    // Simulate save operation
    Future.delayed(const Duration(seconds: 2), () {
      emit(state.copyWith(
        isSaving: false,
        successMessage: 'Configuration saved successfully!',
      ));
    });
  }

  void clearMessages() {
    emit(state.copyWith(
      successMessage: null,
      errorMessage: null,
    ));
  }

  void setError(String error) {
    emit(state.copyWith(errorMessage: error));
  }
}
