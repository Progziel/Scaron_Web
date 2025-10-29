import 'dart:developer' as developer show log;

import 'package:bloc/bloc.dart';
import 'package:elios_app/presentation/logic/reporting/device_repository.dart/device_repo.dart';
import 'package:elios_app/initializer.dart' show sl;
import 'package:elios_app/presentation/logic/device_detail/device_detail_state.dart';

class DeviceDetailCubit extends Cubit<DeviceDetailState> {
  final DeviceRepository deviceRepository = sl<DeviceRepository>();
  final String sign;
  final String goodsId;
  final String email;
  DeviceDetailCubit({required this.sign, required this.goodsId, required this.email}) : super(DeviceDetailState.empty());

  // Get device detail by GoodsID
  Future<void> getDeviceDetailByGoodsId(String goodsId) async {
    developer.log('Fetching device detail for GoodsID: $goodsId', name: 'DeviceDetailCubit');
    emit(state.copyWith(isLoading: true, errorMessage: null));
    final response = await deviceRepository.getDeviceDetailByGoodsId(goodsId: goodsId);
    response.fold(
      (error) {
        developer.log('Error fetching device detail: $error', name: 'DeviceDetailCubit');
        emit(state.copyWith(
          isLoading: false,
          deviceDetail: null,
          errorMessage: error,
        ));
      },
      (deviceDetail) {
        developer.log('Fetched device detail: ${deviceDetail.deviceName}', name: 'DeviceDetailCubit');
        emit(state.copyWith(
          isLoading: false,
          deviceDetail: deviceDetail,
          errorMessage: null,
        ));
      },
    );
  }
}