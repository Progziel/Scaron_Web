import 'package:dio/dio.dart';
import 'package:elios_app/core/constants/app_urls.dart';
import 'package:elios_app/initializer.dart';
import 'package:elios_app/navigation/app_navigation.dart';
import 'package:elios_app/navigation/route_name.dart';
import '../../../core/constants/app_constants.dart';

class TokenRefreshInterceptor extends Interceptor {
  final Dio dio;

  TokenRefreshInterceptor(this.dio);
  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    // 1. Prevent infinite loop: If the failing request is the refresh token API itself,
    // we must NOT try to refresh again. Just log out and bail.
    if (err.requestOptions.path.contains(AppUrls.refreshToken)) {
      await _logoutAndNavigateToLogin();
      return handler.next(err);
    }

    // Check if the error is 401 Unauthorized
    if (err.response?.statusCode == 401) {
      final refreshToken = await localStorage.getRefreshToken();

      // If no refresh token, proceed with the error
      if (refreshToken.isEmpty) {
        await _logoutAndNavigateToLogin();
        return handler.next(err);
      }

      try {
        // Call refresh token API using a separate Dio instance to avoid re-entering interceptors
        final dioRefresh = Dio();
        final response = await dioRefresh.post(
          '$apiUrl${AppUrls.refreshToken}',
          data: {'refreshToken': refreshToken},
          options: Options(headers: {'Content-Type': 'application/json'}),
        );

        if (response.statusCode == 200 &&
            response.data['status'] == 'success') {
          final newAccessToken = response.data['data'] as String?;

          // Validate the new token
          if (newAccessToken != null && newAccessToken.isNotEmpty) {
            // Save new token
            await localStorage.setBearerToken(newAccessToken);
            // Update the original request headers
            final opts = err.requestOptions;
            opts.headers['Authorization'] = 'Bearer $newAccessToken';

            // Retry the original request
            final cloneResponse = await dio.fetch(opts);
            return handler.resolve(cloneResponse);
          } else {
            // Invalid token in response
            await _logoutAndNavigateToLogin();
            return handler.next(err);
          }
        } else {
          // Refresh token API failed
          await _logoutAndNavigateToLogin();
          return handler.next(err);
        }
      } on DioException catch (dioError) {
        // Handle specific Dio errors
        await _logoutAndNavigateToLogin();
        return handler.next(dioError);
      } catch (e) {
        // Handle other unexpected errors
        await _logoutAndNavigateToLogin();
        return handler.next(err);
      }
    }

    // Pass through other errors
    return handler.next(err);
  }

  Future<void> _logoutAndNavigateToLogin() async {
    Initializer.logOut();
  }
}
