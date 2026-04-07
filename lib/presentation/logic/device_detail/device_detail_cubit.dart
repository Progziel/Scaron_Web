import 'dart:developer' as developer show log;
import 'package:bloc/bloc.dart';
import 'package:elios_app/presentation/logic/reporting/device_repository.dart/device_repo.dart';
import 'package:elios_app/initializer.dart' show sl;
import 'dart:async';
import 'package:elios_app/presentation/logic/device_detail/device_detail_state.dart';

class DeviceDetailCubit extends Cubit<DeviceDetailState> {
  final DeviceRepository deviceRepository = sl<DeviceRepository>();

  final String goodsId;
  final String email;
  DeviceDetailCubit({required this.goodsId, required this.email})
      : super(const DeviceDetailState(isLoading: true));

  // Get device detail by GoodsID
  Future<void> getDeviceDetailByGoodsId({bool isRefresh = false}) async {
    if (goodsId.isEmpty) {
      developer.log('goodsId is empty, skipping API call',
          name: 'DeviceDetailCubit');
      emit(state.copyWith(
        isLoading: false,
        deviceDetail: null,
        errorMessage: 'Device ID is required',
      ));
      return;
    }

    developer.log('Fetching device detail for GoodsID: $goodsId',
        name: 'DeviceDetailCubit');
    if (!isRefresh && !state.isLoading) {
      emit(state.copyWith(isLoading: true, errorMessage: null));
    }
    final response = await deviceRepository.getDeviceDetailByGoodsId(
        sn: goodsId, email: email);
    response.fold(
      (error) {
        developer.log('Error fetching device detail: $error',
            name: 'DeviceDetailCubit');
        emit(state.copyWith(
          isLoading: false,
          deviceDetail: null,
          errorMessage: error,
        ));
      },
      (deviceDetail) {
        developer.log('Fetched device detail: ${deviceDetail.deviceName}',
            name: 'DeviceDetailCubit');
        emit(state.copyWith(
          isLoading: false,
          deviceDetail: deviceDetail,
          errorMessage: null,
        ));
        // Fetch flow diagram after getting device detail (SKIP for batteries)
        if ((deviceDetail.deviceType ?? '').toUpperCase() != 'BATTERY') {
          getDeviceFlowDiagram(goodsId);
        }
      },
    );
  }

  // Get device flow diagram
  Future<void> getDeviceFlowDiagram(String sn) async {
    developer.log('Fetching device flow for SN: $sn',
        name: 'DeviceDetailCubit');
    final response = await deviceRepository.getDeviceFlowDiagram(sn: sn);
    response.fold(
      (error) {
        developer.log('Error fetching device flow: $error',
            name: 'DeviceDetailCubit');
        // Don't set error state, just log it
      },
      (deviceFlow) {
        developer.log('Fetched device flow: ${deviceFlow.deviceType}',
            name: 'DeviceDetailCubit');
        emit(state.copyWith(deviceFlow: deviceFlow));
      },
    );
  }

  @override
  Future<void> close() {
    return super.close();
  }
}
