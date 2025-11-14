

import 'package:bloc/bloc.dart';

import '../../../../core/utils/app_logger_util.dart';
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
}
