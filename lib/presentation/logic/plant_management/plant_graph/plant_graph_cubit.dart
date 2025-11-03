import 'package:bloc/bloc.dart';
import '../../../../core/utils/app_logger_util.dart';

import '../../../../data/models/plant_model/plant_over_view_graph_model.dart';
import '../../../../data/repositories/third_party_repository/plant_over_view_respository.dart/plant_over_view_respository.dart';
import 'plant_graph_state.dart';

class PlantGraphCubit extends Cubit<PlantGraphState> {
  final String memberId;
  final String autoGroupId;

  final PlantOverViewRepository plantOverViewRepository =
      PlantOverViewRepository();

  PlantGraphCubit({
    required this.memberId,
    required this.autoGroupId,

  }) : super(const PlantOverviewInitial()) {
    init();
  }
  void init() {
    final now = DateTime.now();
    final currentDate =
        "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}";
    AppLogger.info(
      'PlantGraphCubit initialized, fetching initial data with date: $currentDate',
    );
    fetchPlantOverview(
      memberId: memberId,
      autoGroupId: autoGroupId,
      timePeriod: 'day',
      date: currentDate,

    );
  }

  Future<void> fetchPlantOverview({
    required String memberId,
    required String autoGroupId,
    required String timePeriod,
    required String date,
   
  }) async {
    AppLogger.info(
      'Fetching plant overview: memberId=$memberId, autoGroupId=$autoGroupId, timePeriod=$timePeriod, date=$date',
    );
    emit(const PlantOverviewLoading());

    String apiType;
    switch (timePeriod.toLowerCase()) {
      case 'day':
        apiType = 'day';
        break;
      case 'month':
        apiType = 'month';
        break;
      case 'year':
        apiType = 'year';
        break;
      default:
        apiType = 'day';
    }
    AppLogger.info('Mapped timePeriod=$timePeriod to apiType=$apiType');

    final result = await plantOverViewRepository.plantOverviewGraph(
      

      memberId: memberId,
      autoGroupId: autoGroupId,
      type: apiType,
      date: date,
    );

    result.fold(
      (error) {
        AppLogger.error('Error fetching plant overview: $error');
        emit(PlantOverviewError(error));
      },
      (data) {
        final totals = _calculateTotals(data);
        AppLogger.info('Plant overview loaded: data=$data, totals=$totals');
        emit(
          PlantOverviewLoaded(
            data: data,
            totals: totals,
            selectedTimePeriod: timePeriod,
            selectedDate: date,
          ),
        );
      },
    );
  }

  Map<String, double> _calculateTotals(List<PlantOverviewGraphModel> data) {
    final totals = <String, double>{
      'EPDay': 0.0,
      'ETDay': 0.0,
      'EFDay': 0.0,
      'ELDay': 0.0,
      'EPDayper': 0.0,
      'ELDayper': 0.0,
    };

    for (var overview in data) {
      final type = overview.type;
      if (type != null && totals.containsKey(type)) {
        final pacSum =
            overview.date?.fold<double>(
              0.0,
              (sum, item) => sum + (item.pac?.toDouble() ?? 0.0),
            ) ??
            0.0;
        totals[type] = pacSum;
      }
    }

    return totals;
  }

  void updateTimePeriod(String timePeriod, String date) {
    AppLogger.info('Updating time period: timePeriod=$timePeriod, date=$date');
    fetchPlantOverview(
      memberId: memberId,
      autoGroupId: autoGroupId,
      timePeriod: timePeriod,
      date: date,
    
    );
  }
}
