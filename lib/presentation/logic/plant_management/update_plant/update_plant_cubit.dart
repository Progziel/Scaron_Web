import 'package:elios_app/core/translation/string_keys.dart';
import 'package:elios_app/navigation/app_navigation.dart';
import 'package:elios_app/navigation/route_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elios_app/data/models/plant_model/plant_management_model.dart';
import 'package:elios_app/data/repositories/plant_repository.dart/plant_repository.dart';
import 'package:elios_app/presentation/logic/upload_images/upload_images_cubit.dart';
import '../../../../core/utils/utils.dart';
import 'update_plant_state.dart';

class UpdatePlantCubit extends Cubit<UpdatePlantState> {
  final PlantRepository _repo = PlantRepository();
  final String id;

  UpdatePlantCubit({required this.id}) : super(UpdatePlantState.initial());

  // ────── Controllers ──────
  final plantNameController = TextEditingController();
  final capacityController = TextEditingController();
  final regionController = TextEditingController();
  final traiffController = TextEditingController();
  final timeZoneController = TextEditingController();
  final addressController = TextEditingController();
  final notesController = TextEditingController();

  // NEW – same as AddPlantCubit
  final latController = TextEditingController();
  final longController = TextEditingController();

  // ────── Fetch data + lists ──────
  Future<void> fetchDataAndLists() async {
    emit(state.copyWith(isDataLoading: true));
    await Future.wait([
      fetchPlantById(showLoading: false),
      fetchLists(),
    ]);
    emit(state.copyWith(isDataLoading: false));
  }

  Future<void> fetchPlantById({bool showLoading = true}) async {
    if (showLoading) emit(state.copyWith(isDataLoading: true));
    final response = await _repo.getPlantById(id: id);
    response.fold(
      (error) =>
          emit(state.copyWith(isDataLoading: false, errorMessage: error)),
      (plant) {
        // Fill UI
        plantNameController.text = plant.name ?? '';
        capacityController.text = plant.capacity?.toString() ?? '';
        regionController.text = plant.region ?? '';
        traiffController.text = plant.tariff?.toString() ?? '';
        timeZoneController.text = plant.timeZone ?? '';
        addressController.text = plant.address ?? '';
        notesController.text = plant.notes ?? '';

        // NEW – fill lat/long if they exist on the server
        latController.text = plant.latitude?.toString() ?? '';
        longController.text = plant.longitude?.toString() ?? '';

        emit(state.copyWith(
          plantModel: plant,
          isDataLoading: false,
          isFormValid: _isFormValid(plant),
        ));
      },
    );
  }

  Future<void> fetchLists() async {
    emit(state.copyWith(isLoading: true));
    await Future.wait([
      fetchInstallerList(showLoading: false),
    ]);
    emit(state.copyWith(isLoading: false));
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

  // ────── Update helpers ──────
  void updateName(String v) => _emit(state.plantModel.copyWith(name: v));
  void updateCapacity(String v) =>
      _emit(state.plantModel.copyWith(capacity: num.tryParse(v)));
  void updateRegion(String v) => _emit(state.plantModel.copyWith(region: v));
  void updateTariff(String v) =>
      _emit(state.plantModel.copyWith(tariff: num.tryParse(v)));
  void updateTimeZone(String v) =>
      _emit(state.plantModel.copyWith(timeZone: v));
  void updateAddress(String v) => _emit(state.plantModel.copyWith(address: v));

  // NEW – exactly like AddPlantCubit
  void updateLatitude(String value) {
    final lat = double.tryParse(value);
    final updated = state.plantModel.copyWith(latitude: lat);
    emit(state.copyWith(
        plantModel: updated, isFormValid: _isFormValid(updated)));
  }

  void updateLongitude(String value) {
    final lng = double.tryParse(value);
    final updated = state.plantModel.copyWith(longitude: lng);
    emit(state.copyWith(
        plantModel: updated, isFormValid: _isFormValid(updated)));
  }

  void updatePlantType(String? v) =>
      _emit(state.plantModel.copyWith(plantType: v ?? ''));
  void updateCurrency(String? v) =>
      _emit(state.plantModel.copyWith(currency: v ?? ''));
  void updateGridConnectionType(String? v) =>
      _emit(state.plantModel.copyWith(gridConnectionType: v ?? ''));
  void updateInstallationDate(DateTime? d) =>
      _emit(state.plantModel.copyWith(installationDate: d?.toIso8601String()));
  void updateGridConnectionDate(DateTime? d) => _emit(
      state.plantModel.copyWith(gridConnectionDate: d?.toIso8601String()));
  void updateNotes(String v) => _emit(state.plantModel.copyWith(notes: v));
  void updateNotifyPlantOwner(bool v) =>
      _emit(state.plantModel.copyWith(notifyCustomer: v));
  void updateInstaller(String? id, String name) =>
      _emit(state.plantModel.copyWith(installerId: id));

  void _emit(PlantManagementModel model) {
    emit(state.copyWith(plantModel: model, isFormValid: _isFormValid(model)));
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
        (m.installerId?.isNotEmpty ?? false);
    // lat/long are optional – add them to the check if you want them required
  }

  // ────── API CALL – lat/long are part of `state.plantModel` ──────
  Future<void> updatePlant(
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

    if (images.isEmpty &&
        profile == null &&
        (state.plantModel.plantImage?.isEmpty ?? true)) {
      showCustomSnackbar(
          context: ctx,
          message: StringKeys.imageRequired,
          type: SnackbarType.error);
      return;
    }

    emit(state.copyWith(isLoading: true));

    // `latitude` & `longitude` are already in `state.plantModel`
    final model = state.plantModel.copyWith(
      plantImage: images.isNotEmpty ? images : state.plantModel.plantImage,
      plantProfile: profile ?? state.plantModel.plantProfile,
    );

    final result = await _repo.updatePlant(plantModel: model);
    result.fold(
      (err) {
        emit(state.copyWith(isLoading: false));
        showCustomSnackbar(
            context: ctx, message: err, type: SnackbarType.error);
      },
      (resp) {
        showCustomSnackbar(
            context: ctx,
            message: StringKeys.updatePlantSuccess,
            type: SnackbarType.success);
        AppNavigation.popUntil(RouteName.dashboard);
      },
    );
  }
}
