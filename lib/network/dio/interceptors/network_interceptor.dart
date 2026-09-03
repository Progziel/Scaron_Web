import 'package:dio/dio.dart';
import 'package:elios_app/core/utils/utils.dart';
import '../../../initializer.dart';

class NetworkInterceptor extends Interceptor {
  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    final body = response.data;

    // Globally intercept token expired/unauthorized inside response body
    if (body is Map) {
      bool isUnauthorized = false;
      String? message;

      // Extract fields safely from any Map type
      final status = body['status'] ??
          body['code'] ??
          body['statusCode'] ??
          body['errno'] ??
          body['errorCode'];
      final bodyData = body['data'];

      if (status == 401 || status == "401") {
        isUnauthorized = true;
        message = body['message']?.toString();
      }
      // Check data level (some backends nest status inside data)
      else if (bodyData is Map &&
          (bodyData['status'] == 401 ||
              bodyData['code'] == 401 ||
              bodyData['status'] == "401")) {
        isUnauthorized = true;
        message =
            bodyData['message']?.toString() ?? body['message']?.toString();
      }

        if (isUnauthorized &&
          response.requestOptions.extra['suppressAuthRedirect'] != true) {
        // Exclude OTP required cases which are handled during the auth flow
        if (message == null ||
            (!message.contains("OTP") && !message.contains("two-factor"))) {
          Initializer.logOut();
        }
      }
    }

    // Skip token extraction for third-party APIs if needed
    if (response.requestOptions.extra['isThirdParty'] != true &&
        body != null &&
        body is Map<String, dynamic>) {
      final token = body["token"];
      if (token != null && token is String) {
        localStorage.setBearerToken(token);
      }
    }
    return handler.next(response);
  }

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // Skip adding Authorization header for third-party APIs if needed
    if (options.extra['isThirdParty'] != true) {
      if (getToken.$1) {
        options.headers['Authorization'] = 'Bearer ${getToken.$2}';
      } else {
        // Eagerly reject API calls requiring token if no token is found,
        // unless it's an authorization/public endpoint.
        final path = options.path;
        if (!path.contains('/login') &&
            !path.contains('/register') &&
            !path.contains('/forgot-password') &&
            !path.contains('/verify-otp')) {
          Initializer.logOut();
          return handler.reject(
            DioException(
              requestOptions: options,
              type: DioExceptionType.cancel,
              error: "Token missing. Redirecting to login.",
            ),
          );
        }
      }
    }
    return handler.next(options);
  }
}

