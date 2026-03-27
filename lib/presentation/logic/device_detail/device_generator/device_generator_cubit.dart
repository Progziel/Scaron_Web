import 'dart:async';
import 'package:bloc/bloc.dart';
import '../../../../core/translation/string_keys.dart';
import '../../../../core/utils/app_logger_util.dart';
import '../../../../core/utils/utils.dart';
import '../../../../initializer.dart';
import '../../reporting/device_repository.dart/device_generator_repo.dart';
import 'device_generator_state.dart';

class DeviceGeneratorCubit extends Cubit<DeviceGeneratorState> {
  final deviceGeneratorRepository = sl<DeviceGeneratorRepository>();

  final String goodsId;
  final String email;

  DeviceGeneratorCubit({required this.goodsId, required this.email})
      : super(DeviceGeneratorState.empty()) {
    getDeviceDetailByGoodsId();
  }

  Future<void> getDeviceDetailByGoodsId() async {
    if (goodsId.isEmpty || email.isEmpty) {
      AppLogger.error('goodsId or email is empty, skipping generator API call');
      emit(state.copyWith(
        isLoading: false,
        generatorDetail: null,
        errorMessage: 'Device ID and email are required',
      ));
      return;
    }

    emit(state.copyWith(isLoading: true, errorMessage: null));
    final response = await deviceGeneratorRepository.getDeviceGenerator(
        goodsId: goodsId, email: email);
    response.fold(
      (error) {
        emit(state.copyWith(
          isLoading: false,
          generatorDetail: null,
          errorMessage: error,
        ));
      },
      (generatorDetail) {
        AppLogger.info('Fetched device detail: ${generatorDetail.status}');
        emit(state.copyWith(
          isLoading: false,
          generatorDetail: generatorDetail,
          errorMessage: null,
        ));
      },
    );
  }

  Future<void> updateGenForceMode(int mode, context) async {
    emit(state.copyWith(isLoading: true));

    final response = await deviceGeneratorRepository.updateGeneratorStatus(
      goodsId: goodsId,
      email: email,
      mode: mode,
    );

    response.fold(
      (error) {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: error,
        ));
        // Optionally refetch to confirm
        getDeviceDetailByGoodsId();
      },
      (success) {
        AppLogger.info('GenForce updated to mode: $mode');
        showCustomSnackbar(
            context: context,
            message: StringKeys.generatorUpdateSuccess,
            type: SnackbarType.success);
        getDeviceDetailByGoodsId();
      },
    );
  }

  @override
  Future<void> close() {
    return super.close();
  }
}
