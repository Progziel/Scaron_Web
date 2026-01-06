
import 'package:elios_app/data/models/plant_model/plant_user_list_model.dart';

class AddDeviceState {
  final String sn;
  final String dsn;
  final String deviceType;
  final String selectedUser;
  final List<PlantListModel> userList;
  final bool notifyDeviceOwner;
  final bool isLoading;
  final String? errorMessage;
  final bool isFormValid;

  const AddDeviceState({
    required this.sn,
    this.dsn = '',
    this.deviceType = '',
    this.selectedUser = '',
    this.userList = const [],
    this.notifyDeviceOwner = false,
    this.isLoading = false,
    this.errorMessage,
    this.isFormValid = false,
  });

  factory AddDeviceState.initial() {
    return AddDeviceState(sn: '');
  }

  AddDeviceState copyWith({
    String? sn,
    String? dsn,
    String? deviceType,
    String? selectedUser,
    List<PlantListModel>? userList,
    bool? notifyDeviceOwner,
    bool? isLoading,
    String? errorMessage,
    bool? isFormValid,
  }) {
    return AddDeviceState(
      sn: sn ?? this.sn,
      dsn: dsn ?? this.dsn,
      deviceType: deviceType ?? this.deviceType,
      selectedUser: selectedUser ?? this.selectedUser,
      userList: userList ?? this.userList,
      notifyDeviceOwner: notifyDeviceOwner ?? this.notifyDeviceOwner,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      isFormValid: isFormValid ?? this.isFormValid,
    );
  }
}
