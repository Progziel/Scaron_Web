import 'package:dartz/dartz.dart';
import 'package:elios_app/data/models/user_model/other_user_model.dart';
import 'package:elios_app/core/constants/app_urls.dart';
import 'package:elios_app/core/utils/app_logger_util.dart';
import 'package:elios_app/initializer.dart';

class OtherUserRepository {
  
  Future<Either<String, OtherUserModel>> getOtherUserById({
    required String userId,
  }) async {
    final response = await networkRepository.get(
      url: AppUrls.getUserDetailById,
      extraQuery: {'userId': userId},
    );

    if (!response.failed) {
      final user = OtherUserModel.fromJson(response.data["data"]);

      return right(user);
    }
    return left(response.message);
  }

  Future<Either<String, OtherUserModel>> otherUserUpdate({
    required OtherUserModel updateModel,
  }) async {
    final response = await networkRepository.put(
      url: AppUrls.updateUser,
      data: updateModel.toJson(),
    );

    if (!response.failed) {
      AppLogger.success('Update User Response: ${response.data}');
      return right(OtherUserModel.fromJson(response.data["data"]));
    }
    AppLogger.error('Update User Failed: ${response.message}');
    return left(response.message);
  }

  Future<Either<String, bool>> otherUserChangePassword({
    required String newPassword,
    required String userId,
  }) async {
    final response = await networkRepository.post(
      url: AppUrls.resetPassword,
      data: {"userId": userId, "newPassword": newPassword.trim()},
    );
    if (!response.failed) {
      return right(true);
    }
    return left(response.message);
  }
}
