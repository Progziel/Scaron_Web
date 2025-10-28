import 'package:dio/dio.dart';
import 'package:elios_app/core/utils/utils.dart';
import '../../../initializer.dart';

class NetworkInterceptor extends Interceptor {
  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    final body = response.data;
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
    if (options.extra['isThirdParty'] != true && getToken.$1) {
      options.headers['Authorization'] = 'Bearer ${getToken.$2}';
    }
    return handler.next(options);
  }
}

