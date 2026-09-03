import 'dart:async';
import 'dart:developer';
import 'package:dio/dio.dart';
import 'dio/dio_client.dart';
import 'network_monitor.dart';
import 'network_response.dart';
import '../initializer.dart';

class NetworkRepository {
  final DioClient dioClient = DioClient();
  final NetworkMonitor networkMonitor = NetworkMonitor();

  Future<NetworkResponse> request({
    required String method,
    required String url,
    String? baseUrl,
    Object? data,
    Map<String, dynamic>? queryParameters,
    bool isThirdParty = false,
    bool useFormUrlEncoded = false, // New flag for x-www-form-urlencoded
    bool suppressAuthRedirect = false,
  }) async {
    if (!await networkMonitor.checkConnection()) {
      log("No internet connection");
      return NetworkResponse(
        message: "No internet connection",
        data: null,
        success: false,
        failed: true,
      );
    }

    final completer = Completer<NetworkResponse>();
    late NetworkResponse networkResponse;
    StreamSubscription? networkSubscription;

    networkSubscription = networkMonitor.onConnectivityChanged.listen(
      (hasConnection) {
        if (!hasConnection && !completer.isCompleted) {
          networkResponse = NetworkResponse(
            message: "Internet connection lost",
            data: null,
            failed: true,
            success: false,
          );
          completer.completeError(networkResponse);
        }
      },
    );

    try {
      final response = await dioClient.request(
        method: method,
        url: url,
        baseUrl: baseUrl,
        data: data,
        queryParameters: queryParameters,
        useFormUrlEncoded: useFormUrlEncoded,
        suppressAuthRedirect: suppressAuthRedirect,
      );

      networkResponse = isThirdParty
          ? NetworkResponse.fromThirdParty(data: response.data)
            : _handleResponse(response,
              suppressAuthRedirect: suppressAuthRedirect);
      completer.complete(networkResponse);
    } on DioException catch (e) {
      log("Caught in DIO CATCH!");
      if (!completer.isCompleted) {
        networkResponse = DioClient.handleDioError(e);
        networkResponse.failed = true;
        completer.completeError(networkResponse);
        return networkResponse;
      }
    } on NetworkResponse catch (e) {
      log("Caught in NETWORK CATCH!");
      if (!completer.isCompleted) {
        networkResponse = e;
        networkResponse.failed = true;
        completer.completeError(networkResponse);
        return networkResponse;
      }
    } catch (e) {
      if (!completer.isCompleted) {
        log("Caught in NORMAL CATCH!");
        networkResponse = NetworkResponse(
          message: "An unexpected error occurred",
          data: null,
          success: false,
          failed: true,
        );
        completer.completeError(networkResponse);
        return networkResponse;
      }
    } finally {
      await networkSubscription.cancel();
    }

    return networkResponse;
  }

  Future<NetworkResponse> get({
    required String url,
    String? baseUrl,
    Map<String, dynamic>? extraQuery,
    bool isThirdParty = false,
    bool useFormUrlEncoded = false,
  }) =>
      request(
        method: 'GET',
        url: url,
        baseUrl: baseUrl,
        queryParameters: extraQuery,
        isThirdParty: isThirdParty,
        useFormUrlEncoded: useFormUrlEncoded,
      );

  Future<NetworkResponse> post({
    required String url,
    String? baseUrl,
    Object? data,
    bool isThirdParty = false,
    bool useFormUrlEncoded = false, // Pass the flag
    bool suppressAuthRedirect = false,
  }) =>
      request(
        method: 'POST',
        url: url,
        baseUrl: baseUrl,
        data: data,
        isThirdParty: isThirdParty,
        useFormUrlEncoded: useFormUrlEncoded,
        suppressAuthRedirect: suppressAuthRedirect,
      );

  Future<NetworkResponse> patch({
    required String url,
    String? baseUrl,
    Object? data,
    bool isThirdParty = false,
  }) =>
      request(
        method: 'PATCH',
        url: url,
        baseUrl: baseUrl,
        data: data,
        isThirdParty: isThirdParty,
      );

  Future<NetworkResponse> put({
    required String url,
    String? baseUrl,
    Object? data,
    bool isThirdParty = false,
  }) =>
      request(
        method: 'PUT',
        url: url,
        baseUrl: baseUrl,
        data: data,
        isThirdParty: isThirdParty,
      );

  Future<NetworkResponse> delete({
    required String url,
    String? baseUrl,
    bool isThirdParty = false,
    bool suppressAuthRedirect = false,
  }) =>
      request(
        method: 'DELETE',
        url: url,
        baseUrl: baseUrl,
        isThirdParty: isThirdParty,
        suppressAuthRedirect: suppressAuthRedirect,
      );

  NetworkResponse _handleResponse(Response response,
      {bool suppressAuthRedirect = false}) {
    final body = response.data;

    // Intercept token expired inside 200 OK responses
    if (body is Map<String, dynamic> &&
        (body['status'] == 401 || body['code'] == 401)) {
      final message = body['message']?.toString() ?? "";
      // Exclude OTP required (handled in Auth)
      if (!suppressAuthRedirect && !message.contains("OTP")) {
        Initializer.logOut();
      }
      throw NetworkResponse(
        failed: true,
        message: message.isNotEmpty ? message : "Session expired",
      );
    }

    if (response.statusCode == 200 || response.statusCode == 201) {
      return NetworkResponse(
        data: body,
        message: body is Map<String, dynamic> ? body["message"] ?? "" : "",
        success: true,
      );
    }
    throw NetworkResponse(
      failed: true,
      message: body is Map<String, dynamic>
          ? body["message"] ?? "Something went wrong"
          : "Something went wrong",
    );
  }
}
