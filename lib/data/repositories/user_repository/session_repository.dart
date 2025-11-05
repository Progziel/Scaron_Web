import 'package:dartz/dartz.dart';
import 'package:elios_app/core/constants/app_urls.dart';
import 'package:elios_app/core/utils/app_logger_util.dart';
import 'package:elios_app/initializer.dart';

import '../../models/user_model/session_model.dart';

class SessionRepository {

  Future<Either<String, SessionModel>> getActiveSessions() async {
    final response = await networkRepository.get(
      url: AppUrls.getActiveSession,
    );
    if (!response.failed) {
      AppLogger.info('Active sessions response: ${response.data}');
      return right(SessionModel.fromJson(response.data));
    }
    return left(response.message);
  }

  Future<Either<String, bool>> logOutAllSessions() async {
    
    final response = await networkRepository.post(
      url: AppUrls.logOutAllSession,
    );
    if (!response.failed) {
      AppLogger.success('Session Logout: ${response.data}');
      return right(true);
    }
    AppLogger.error('Session Logout Failed: ${response.message}');
    return left(response.message);
  }
}