import 'package:elios_app/presentation/logic/add_device/add_device_state.dart';
import 'package:elios_app/presentation/logic/plant_management/plant_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/core/utils/app_logger_util.dart';
import 'package:elios_app/data/repositories/add_device/add_device_repo.dart';
import 'package:elios_app/data/models/plant_model/plant_user_list_model.dart';  
import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/navigation/app_navigation.dart';
import 'package:elios_app/core/utils/utils.dart'; 
import 'package:elios_app/navigation/route_name.dart';

class AddDeviceCubit extends Cubit<AddDeviceState> {
  final AddDeviceRepo addDeviceRepo = AddDeviceRepo();

  late final TextEditingController _serialNumberController;

  AddDeviceCubit() : super(AddDeviceState.initial()) {
    _serialNumberController = TextEditingController();
  }

  TextEditingController get serialNumberController => _serialNumberController;

  void updateSerialNumber(String sn) {
    emit(state.copyWith(sn: sn));
  }

  void updateDeviceType(String type) {
    emit(state.copyWith(deviceType: type));
  }

  void updateSelectedUser(String userId) {
    emit(state.copyWith(selectedUser: userId));
  }

  void updateUserList(List<PlantListModel> list) {
    emit(state.copyWith(userList: list));
  }

  Future<void> loadPlants(BuildContext context) async {
    final plantCubit = context.read<PlantListCubit>();
    plantCubit.refresh();
  }

  Future<void> onAddDevice(
    
    BuildContext context,
    String sn,
    String deviceType,
    String selectedPlantId,
  ) async {
    emit(state.copyWith(isLoading: true));

    final response = await addDeviceRepo.addDevice(
      plantId: selectedPlantId,
      sn: sn,
      deviceType: deviceType,
    );

    response.fold(
      (error) {
        AppLogger.error('Error adding device: $error');
        showCustomSnackbar(
          context: context,
          message: error,
          type: SnackbarType.error,
        );
        emit(state.copyWith(isLoading: false));
      },
      (success) {
        AppLogger.success(StringKeys.deviceSuccess);
        showCustomSnackbar(
          context: context,
          message: StringKeys.deviceSuccess,
          type: SnackbarType.success,
        );
        emit(state.copyWith(isLoading: false));
        AppLogger.success('Device added successfully: ${success.sn}');
        
        // Navigate to device management list after successful addition
        AppNavigation.pushReplacementNamed(RouteName.devicemanagement);
        // showDialog(
        //   context: context,
        //   barrierDismissible: false,
        //   builder: (_) => DynamicPopup(
        //     showTwoButtons: false,
        //     imageAsset: AppImages.successPng,
        //     title: StringKeys.deviceSuccess,
        //     details: {
        //       StringKeys.deviceType: state.deviceType,
        //       StringKeys.sn: state.sn,
        //     },
        //     buttonText: StringKeys.view,
        //     secondButtonBgColor: AppColors.white,
        //     secondButtonBorderColor: AppColors.lightGrey,
        //     secondButtonText: StringKeys.viewPlant,
        //     secondButtonTextColor: AppColors.darkGrey,
        //     showHeaderButton: true,
        //     onClose: () {
        //       Navigator.pop(context);
        //       AppNavigation.clearStackAndNavigateTo(RouteName.bottomBar);
        //     },
        //     onHeaderButtonPressed: () {
        //       Navigator.pop(context);
        //       reset();
        //       AppNavigation.pushNamed(RouteName.remoteSetting);
        //     },
        //     onSecondButtonPressed: () async {},
        //     // onSecondButtonPressed: () {
        //     //   Navigator.pop(context);
        //     //   // // AppNavigation.pushNamed(
        //     //   //   RouteName.deviceove,
        //     //   //   extra: PlantOverviewArgs(
        //     //   //     plantId: submitModel.id ?? '',
        //     //   //     sign: "sign",
        //     //   //     autoId: submitModel.autoID ?? '',
        //     //   //     email: localStorage.getUser()?.email??"",
        //     //   //     plantName: submitModel.name ?? '',
        //     //   //   ),
        //     //   // );
        //     // },
        //     onButtonPressed: () async {
        //       final repo = SignatureRepository();
        //       final signResult = await repo.signatureLogin(
        //         email: customerEmail ?? '',
        //       );
        //       String signToPass = '';
        //       if (signResult.isRight()) {
        //         signToPass = signResult.getOrElse(
        //           () => throw UnimplementedError(),
        //         );
        //       } else {}
        //       Navigator.pop(context);
        //       reset();
        //       AppNavigation.pushNamed(
        //         RouteName.deviceOverview,
        //         extra: DeviceArgs(
        //           goodsId: goodsIds ?? '',
        //           email: customerEmail ?? '',
        //           sign: signToPass,
        //         ),
        //       );
        //       Navigator.pop(context);
        //       reset();
        //       AppNavigation.pushNamed(
        //         RouteName.deviceOverview,
        //         extra: DeviceArgs(
        //           goodsId: goodsIds ?? '',
        //           email: customerEmail ?? '',
        //           sign: signToPass,
        //         ),
        //       );
        //     },
        //   ),
        // );
      },
    );
  }

  void reset() {
    _serialNumberController.clear();
    emit(AddDeviceState.initial());
    AppLogger.info('AddDeviceCubit reset, instance: $hashCode');
  }

  @override
  Future<void> close() {
    _serialNumberController.dispose();
    return super.close();
  }
}
