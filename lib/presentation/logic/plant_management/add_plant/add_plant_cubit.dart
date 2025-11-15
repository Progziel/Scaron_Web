import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/navigation/app_navigation.dart';
import 'package:elios_app/navigation/route_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/core/utils/app_logger_util.dart';
import 'package:elios_app/data/models/plant_model/plant_management_model.dart';
import 'package:elios_app/data/repositories/plant_repository.dart/plant_repository.dart';
import 'package:elios_app/presentation/logic/upload_images/upload_images_cubit.dart';
import '../../../../core/styles/app_images.dart';
import '../../../../core/styles/theme/app_color.dart';
import '../../../../core/utils/utils.dart';
import '../../../view/devicemanagement/components/dynamic_popup.dart';
import 'add_plant_state.dart';

class AddPlantCubit extends Cubit<AddPlantState> {
  final PlantRepository _repo = PlantRepository();

  AddPlantCubit() : super(AddPlantState.initial()) {
    fetchLists();
  }

  // ────── Controllers (kept public for the UI) ──────
  final plantNameController = TextEditingController();
  final capacityController = TextEditingController();
  final regionController = TextEditingController();
  final traiffController = TextEditingController();
  final timeZoneController = TextEditingController();
  final addressController = TextEditingController();
  final notesController = TextEditingController();
    final latController = TextEditingController();
  final longController = TextEditingController();

  // ────── Updates ──────
  void updateName(String v) => _emit(state.plantModel.copyWith(name: v));

  void updateCapacity(String v) =>
      _emit(state.plantModel.copyWith(capacity: num.tryParse(v)));
  void updateRegion(String v) => _emit(state.plantModel.copyWith(region: v));
  void updateTariff(String v) =>
      _emit(state.plantModel.copyWith(tariff: num.tryParse(v)));
  void updateTimeZone(String v) =>
      _emit(state.plantModel.copyWith(timeZone: v));
  void updateAddress(String v) => _emit(state.plantModel.copyWith(
        address: v,
        latitude: 24.8607,
        longitude: 67.0011,
      ));
    void updateLatitude(String value) {
    final lat = double.tryParse(value);
    final updatedModel = state.plantModel.copyWith(latitude: lat);
    emit(
      state.copyWith(
        plantModel: updatedModel,
        isFormValid: _isFormValid(updatedModel),
      ),
    );
  }

  void updateLongitude(String value) {
    final lon = double.tryParse(value);
    final updatedModel = state.plantModel.copyWith(longitude: lon);
    emit(
      state.copyWith(
        plantModel: updatedModel,
        isFormValid: _isFormValid(updatedModel),
      ),
    );
  }
  void updatePlantType(String? value) {
    final updatedModel = state.plantModel.copyWith(plantType: value ?? '');
    emit(state.copyWith(
        plantModel: updatedModel, isFormValid: _isFormValid(updatedModel)));
  }

  void updateCurrency(String? value) {
    final updatedModel = state.plantModel.copyWith(currency: value ?? '');
    emit(state.copyWith(
        plantModel: updatedModel, isFormValid: _isFormValid(updatedModel)));
  }

  void updateGridConnectionType(String? value) {
    final updatedModel =
        state.plantModel.copyWith(gridConnectionType: value ?? '');
    emit(state.copyWith(
        plantModel: updatedModel, isFormValid: _isFormValid(updatedModel)));
  }

  void updateInstallationDate(DateTime? d) =>
      _emit(state.plantModel.copyWith(installationDate: d?.toIso8601String()));

  void updateGridConnectionDate(DateTime? d) => _emit(
      state.plantModel.copyWith(gridConnectionDate: d?.toIso8601String()));
  void updateNotes(String v) =>
      _emit(state.plantModel.copyWith(notes: v, imagesNotes: v));
  void updateNotifyPlantOwner(bool v) =>
      _emit(state.plantModel.copyWith(notifyCustomer: v));

  void updateSelectedUser(String? id, String email) =>
      _emit(state.plantModel.copyWith(customerId: id, customerEmail: email));

  void updateInstaller(String? id, String name) =>
      _emit(state.plantModel.copyWith(installerId: id));

  // ────── Helpers ──────
  void _emit(PlantManagementModel model) {
    emit(state.copyWith(
      plantModel: model,
      isFormValid: _isFormValid(model),
    ));
  }

  bool _isFormValid(PlantManagementModel m) {
    return (m.name?.isNotEmpty ?? false) &&
        (m.plantType?.isNotEmpty ?? false) &&
        m.capacity != null &&
        (m.region?.isNotEmpty ?? false) &&
        m.tariff != null &&
        (m.timeZone?.isNotEmpty ?? false) &&
        (m.address?.isNotEmpty ?? false) &&
        (m.currency?.isNotEmpty ?? false) &&
        (m.installationDate?.isNotEmpty ?? false) &&
        (m.gridConnectionType?.isNotEmpty ?? false) &&
        (m.gridConnectionDate?.isNotEmpty ?? false) &&
        (m.notes?.isNotEmpty ?? false) &&
        (m.customerId?.isNotEmpty ?? false) &&
        (m.installerId?.isNotEmpty ?? false);
  }

  // ────── Load lists ──────
  Future<void> fetchLists() async {
    emit(state.copyWith(isLoading: true));
    await Future.wait([
      fetchUserList(showLoading: false),
      fetchInstallerList(showLoading: false)
    ]);
    emit(state.copyWith(isLoading: false));
  }

  Future<void> fetchUserList({bool showLoading = true}) async {
    if (showLoading) emit(state.copyWith(isLoading: true));
    final r = await _repo.getPlantUserList(role: "CUSTOMER");
    r.fold(
      (e) => emit(state.copyWith(isLoading: false, errorMessage: e)),
      (res) => emit(state.copyWith(isLoading: false, userList: res.data ?? [])),
    );
  }

  Future<void> fetchInstallerList({bool showLoading = true}) async {
    if (showLoading) emit(state.copyWith(isLoading: true));
    final r = await _repo.getPlantUserList(role: "INSTALLER");
    r.fold(
      (e) => emit(state.copyWith(isLoading: false, errorMessage: e)),
      (res) =>
          emit(state.copyWith(isLoading: false, installerList: res.data ?? [])),
    );
  }

  // ────── API CALL ──────
  Future<void> createPlant(
      BuildContext ctx, GlobalKey<FormState> formKey) async {
    if (!formKey.currentState!.validate()) {
      showCustomSnackbar(
          context: ctx,
          message: StringKeys.allFieldsRequired,
          type: SnackbarType.error);
      return;
    }

    final uploadCubit = ctx.read<UploadImageCubit>();
    final images = List<String>.from(uploadCubit.state.mediaFilesUrls);
    final profile = uploadCubit.state.singleImageUrl;

    if (images.isEmpty && profile == null) {
      showCustomSnackbar(
          context: ctx,
          message: StringKeys.imageRequired,
          type: SnackbarType.error);

      return;
    }

    emit(state.copyWith(isLoading: true));
    final model = state.plantModel.copyWith(
      plantImage: images,
      plantProfile: profile,
    );

    AppLogger.info('Submitting: ${model.toJson()}');
    final customerEmail = state.plantModel.customerEmail ?? '';
    final result = await _repo.addPlant(plantModel: model);

    result.fold(
      (err) {
        emit(state.copyWith(isLoading: false));

        showCustomSnackbar(
            context: ctx, message: err, type: SnackbarType.error);
      },
      (resp) {
        emit(AddPlantState.initial());
        formKey.currentState?.reset();
        _clearAll();
        uploadCubit.clearAllImages();
        showCustomSnackbar(
            context: ctx,
            message: StringKeys.addPlantSuccess,
            type: SnackbarType.success);
        final createdPlant = resp;
        showDialog(
          context: ctx,
          barrierDismissible: false,
          builder: (dialogContext) => DynamicPopup(
            onButtonPressed: () async {
              Navigator.of(dialogContext).pop();
              AppNavigation.pushNamed(
                RouteName.plantDetail,
                pathParameters: {'plantId': createdPlant.id ?? ''},
                extra: {
                  'autoId': createdPlant.autoID ?? '',
                  'email': createdPlant.customerEmail ?? '',
                  'plantName': createdPlant.name ?? '',
                  'sign': '',
                },
              );
            },

            showTwoButtons: false,
            imageAsset: AppImages.success,
            title: StringKeys.plantSuccessfully,
            details: {
              StringKeys.plantName: createdPlant.name ?? '',
              StringKeys.plantType: createdPlant.plantType ?? '',
              StringKeys.gridConnectionType:
                  createdPlant.gridConnectionType ?? '',
              StringKeys.capacity: createdPlant.capacity?.toString() ?? '',
            },
            buttonText: StringKeys.viewPlant,
            secondButtonBgColor: AppColors.white,
            secondButtonBorderColor: AppColors.lightGrey,
            secondButtonText: '',
            secondButtonTextColor: AppColors.darkGrey,
            onClose: () {
              Navigator.of(dialogContext).pop();
              AppNavigation.popUntil(RouteName.dashboard);
            },

            // onButtonPressed: () {
            //   Navigator.pop(context);
            //   AppNavigation.pushNamed(RouteName.addDevice);
            // },
          ),
        );
        //  AppNavigation.popUntil(RouteName.dashboard);
      },
    );
  }

  void _clearAll() {
    plantNameController.clear();
    capacityController.clear();
    regionController.clear();
    traiffController.clear();
    timeZoneController.clear();
    addressController.clear();
    notesController.clear();
  }
}
