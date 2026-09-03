import 'package:dartz/dartz.dart';
import 'package:elios_app/data/models/user_model/user_model.dart';
import 'package:elios_app/initializer.dart';

import '../../../core/constants/app_urls.dart';
import '../../../core/utils/app_logger_util.dart';

enum LoginStatus {
  success,
  requiresOtp,
}

class AuthRepository {
  Future<Either<String, LoginStatus>> login({
    required String email,
    required String password,
  }) async {
    final response = await networkRepository.post(
      url: AppUrls.login,
      data: {
        "email": email.trim(),
        "password": password.trim(),
      },
    );

    if (!response.failed) {
      final data = response.data["data"];

      // Check if OTP (TFA) is required
      if (data is Map &&
          data["status"] == 401 &&
          data["message"]?.toString().contains("OTP") == true) {
        return right(LoginStatus.requiresOtp);
      }

      // Successful login
      final user = UserModel.fromJson(data);
      localStorage.setUser(user);
      localStorage.setBearerToken(user.accessToken ?? '');
      localStorage.setRefreshToken(user.refreshToken ?? '');

      return right(LoginStatus.success);
    }

    return left(response.message);
  }

  Future<Either<String, bool>> register({
    required String email,
    required String password,
    required String name,
  }) async {
    final response = await networkRepository.post(
      url: AppUrls.register,
      data: {
        "email": email.trim(),
        "password": password.trim(),
        "name": name.trim(),
      },
    );
    if (!response.failed) {
      return right(true);
    }
    return left(response.message);
  }

  Future<Either<String, bool>> resetPassword({
    required String newPassword,
  }) async {
    final response = await networkRepository.post(
      url: AppUrls.resetPassword,
      data: {"newPassword": newPassword.trim()},
    );
    if (!response.failed) {
      return right(true);
    }
    return left(response.message);
  }

  Future<Either<String, bool>> forgetPassword({required String email}) async {
    final response = await networkRepository.post(
      url: AppUrls.forgotPassword,
      data: {"email": email.trim()},
    );
    if (!response.failed) {
      return right(true);
    }
    return left(response.message);
  }

  Future<Either<String, bool>> verifyOtp({
    required String email,
    required int otp,
  }) async {
    final response = await networkRepository.post(
      url: AppUrls.verifyOtp,
      data: {"email": email.trim(), "otp": otp},
    );
    if (!response.failed) {
      final user = UserModel.fromJson(response.data["data"]);
      localStorage.setUser(user);
      // localStorage.setString("user", jsonEncode(user.toJson()));
      // sl<UserStore>().setUser(user);
      localStorage.setBearerToken(user.accessToken ?? '');
      localStorage.setRefreshToken(user.refreshToken ?? '');

      // updateFcmToken();
      return right(true);
    }
    return left(response.message);
  }

  Future<Either<String, bool>> resendOtp({required String email}) async {
    final response = await networkRepository.post(
      url: AppUrls.forgotPassword,
      data: {"email": email.trim()},
    );
    if (!response.failed) {
      return right(true);
    }
    return left(response.message);
  }

  Future<Either<String, bool>> deleteAccount() async {
    final response = await networkRepository.delete(url: AppUrls.deleteAccount);
    if (!response.failed) {
      return right(true);
    }
    return left(response.message);
  }

  Future<Either<String, bool>> loginAndDeleteAccount({
    required String email,
    required String password,
  }) async {
    final loginResponse = await networkRepository.post(
      url: AppUrls.login,
      suppressAuthRedirect: true,
      data: {
        'email': email.trim(),
        'password': password.trim(),
      },
    );

    if (loginResponse.failed) {
      return left(loginResponse.message);
    }

    final data = loginResponse.data['data'];
    if (data is! Map || data['status'] == 401) {
      return left(data is Map ? (data['message']?.toString() ?? 'Unable to verify credentials') : 'Unable to verify credentials');
    }

    final accessToken = data['accessToken']?.toString() ?? '';
    if (accessToken.isEmpty) {
      return left('Unable to verify credentials');
    }

    await localStorage.setBearerToken(accessToken);
    try {
      return await networkRepository.delete(
        url: AppUrls.deleteAccount,
        suppressAuthRedirect: true,
      ).then((response) => response.failed
          ? left(response.message)
          : right(true));
    } finally {
      localStorage.remove('accessToken');
      localStorage.remove('refreshToken');
    }
  }

  Future<Either<String, bool>> logOut() async {
    final response = await networkRepository.post(
        url: AppUrls.logOutCurrent,
        data: {"refreshToken": localStorage.getRefreshToken()});

    if (!response.failed) {
      return right(true);
    }
    return left(response.message);
  }

  Future<Either<String, UserModel>> updateFcmToken(
      {required String userId, required String fcmToken}) async {
    final response = await networkRepository.put(
      url: AppUrls.updateUser,
      data: {"userId": userId, "fcmToken": fcmToken},
    );

    if (!response.failed) {
      AppLogger.success('Update User Response: ${response.data}');
      return right(UserModel.fromJson(
          response.data["data"])); // Parse from response.data["data"]
    }
    AppLogger.error('Update User Failed: ${response.message}');
    return left(response.message);
  }
}
