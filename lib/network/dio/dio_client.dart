import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../../core/constants/app_constants.dart';
import '../../initializer.dart';
import '../network_response.dart';
import 'interceptors/network_interceptor.dart';
import 'interceptors/retry_interceptor.dart';
import 'interceptors/refresh_token_interceptor.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class DioClient {
  final Dio _dio;

  DioClient() : _dio = Dio() {
    _initializeDioClient(_dio);
  }

  static const int maxRetries = 2;
  static const int retryDelay = 1;

  void _initializeDioClient(Dio dio) {
    dio.options = BaseOptions(
      baseUrl: apiUrl,
      headers: {'Content-Type': 'application/json'},
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 20),
    );

    dio.interceptors.addAll([
      TokenRefreshInterceptor(dio),
      RetryInterceptor(
        dio: dio,
        options: RetryOptions(
          retries: maxRetries,
          retryInterval: const Duration(seconds: retryDelay),
          retryEvaluator: (error) async {
            if (error.response?.statusCode == 401) {
              Initializer.logOut();
              return false;
            } else if (error.type == DioExceptionType.connectionError ||
                error.type == DioExceptionType.connectionTimeout ||
                error.type == DioExceptionType.receiveTimeout ||
                (error.response?.statusCode != null &&
                    error.response!.statusCode! >= 500)) {
              return true;
            }
            return false;
          },
        ),
      ),
      NetworkInterceptor(),
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: false,
        error: true,
        compact: true,
        maxWidth: 90,
        enabled: kDebugMode,
      ),
    ]);
  }

  Future<Response> request({
    required String method,
    required String url,
    String? baseUrl,
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    bool useFormUrlEncoded = false, // New flag for x-www-form-urlencoded
    bool suppressAuthRedirect = false,
  }) async {
    final requestOptions = options ?? Options(method: method);
    requestOptions.extra = {
      ...requestOptions.extra ?? {},
      'suppressAuthRedirect': suppressAuthRedirect,
    };

    // Handle x-www-form-urlencoded for POST requests
    if (useFormUrlEncoded && data is Map<String, dynamic>) {
      requestOptions.headers = {
        ...requestOptions.headers ?? {},
        'Content-Type': 'application/x-www-form-urlencoded',
      };
      // Convert map to URL-encoded string
      final formData = data.entries
          .map((e) =>
              '${Uri.encodeQueryComponent(e.key)}=${Uri.encodeQueryComponent(e.value.toString())}')
          .join('&');
      data = formData;
    }

    if (baseUrl != null) {
      final customDio = Dio();
      _initializeDioClient(customDio);
      customDio.options.baseUrl = baseUrl;
      return customDio.request(
        url,
        data: data,
        queryParameters: queryParameters,
        options: requestOptions..extra?['isThirdParty'] = true,
      );
    }

    return _dio.request(
      url,
      data: data,
      queryParameters: queryParameters,
      options: requestOptions,
    );
  }

  static NetworkResponse handleDioError(DioException error) {
    String message = "";
    dynamic data = "";
    bool success = false;
    if (error.response?.data != null) {
      final responseData = error.response!.data;
      if (responseData is Map) {
        message =
            responseData["message"]?.toString() ?? "Unknown error occurred";
        data = responseData["data"] ?? "";
        success = responseData["success"] ?? false;

        // Extra check for 401 in error body
        if (!error.requestOptions.extra['suppressAuthRedirect'] &&
          (error.response?.statusCode == 401 ||
            responseData["status"] == 401 ||
            responseData["code"] == 401)) {
          Initializer.logOut();
        }
      } else {
        data = responseData;
        message = "Unexpected response format";
        if (error.response?.statusCode == 401) {
          Initializer.logOut();
        }
      }
    } else {
      switch (error.type) {
        case DioExceptionType.cancel:
          message = "Request to API server was cancelled";
          break;
        case DioExceptionType.connectionError:
          message = "Failed connection to API server";
          break;
        case DioExceptionType.connectionTimeout:
          message = "Connection timed out";
          break;
        case DioExceptionType.unknown:
          message = "A Server Error Occurred!";
          break;
        case DioExceptionType.receiveTimeout:
          message = "Receive timeout in connection with API server";
          break;
        case DioExceptionType.badResponse:
          message =
              "Received invalid status code: ${error.response?.statusCode}";
          break;
        case DioExceptionType.sendTimeout:
          message = "Send timeout in connection with API server";
          break;
        case DioExceptionType.badCertificate:
          message = "Incorrect certificate";
          break;
      }
    }
    return NetworkResponse(message: message, data: data, success: success);
  }
}
