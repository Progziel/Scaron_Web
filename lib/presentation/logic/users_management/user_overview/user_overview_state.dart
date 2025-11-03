import 'package:elios_app/data/models/paginate/paginate.dart';
import 'package:elios_app/data/models/plant_model/plant_api_model.dart';
import 'package:elios_app/data/models/user_model/user_list_model.dart';

class UserOverviewState {
  final bool isLoading;
  final String? errorMessage;
  final Paginate<PlantApiModel> plants;
  final List<UserListModel> users;
  final List<dynamic> devices; // device model list
  final String deviceType; // INVERTER | BATTERY

  UserOverviewState({
    this.isLoading = false,
    this.errorMessage,
    Paginate<PlantApiModel>? plants,
    List<UserListModel>? users,
    List<dynamic>? devices,
    this.deviceType = 'INVERTER',
  })  : plants = plants ?? Paginate<PlantApiModel>.empty(),
        users = users ?? const [],
        devices = devices ?? const [];

  factory UserOverviewState.initial() => UserOverviewState();

  UserOverviewState copyWith({
    bool? isLoading,
    String? errorMessage,
    Paginate<PlantApiModel>? plants,
    List<UserListModel>? users,
    List<dynamic>? devices,
    String? deviceType,
  }) {
    return UserOverviewState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
      plants: plants ?? this.plants,
      users: users ?? this.users,
      devices: devices ?? this.devices,
      deviceType: deviceType ?? this.deviceType,
    );
  }
}


