import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../data/repositories/third_party_repository/device_repository/battery_graph_repo.dart';
import 'battery_detail_state.dart';

class BatteryDetailCubit extends Cubit<BatteryDetailState> {
  final BatteryThirdPartyRepository _repository;
  final String sn;

  BatteryDetailCubit(this._repository, {required this.sn}) : super(BatteryDetailState()) {
    fetchDetail();
  }

  Future<void> fetchDetail() async {
    emit(state.copyWith(status: BatteryDetailStatus.loading));
    final result = await _repository.getBatteryDetail(sn: sn);
    result.fold(
      (error) => emit(state.copyWith(
        status: BatteryDetailStatus.error,
        errorMessage: error,
      )),
      (data) => emit(state.copyWith(
        status: BatteryDetailStatus.success,
        data: data,
      )),
    );
  }
}
