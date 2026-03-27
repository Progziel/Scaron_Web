import 'package:dartz/dartz.dart';
import 'package:elios_app/core/constants/app_urls.dart';
import 'package:elios_app/data/models/states_activity_model.dart';
import 'package:elios_app/initializer.dart';

class StatesActivityRepository {
  Future<Either<String, StatesActivityModel>> getStatesActivity() async {
    try {
      final response = await networkRepository.get(
        url: AppUrls.statesActivity,
      );

      if (!response.failed) {
        final rawData = response.data['data'];

        if (rawData is Map<String, dynamic>) {
          final statesActivity = StatesActivityModel.fromJson(rawData);
          return right(statesActivity);
        } else {
          return left('Invalid data format received from server');
        }
      } else {
        return left(response.message.isNotEmpty
            ? response.message
            : 'Failed to fetch states activity data');
      }
    } catch (e) {
      return left('Network error: ${e.toString()}');
    }
  }
}
