import 'package:dartz/dartz.dart';
import 'package:elios_app/core/constants/app_urls.dart';
import 'package:elios_app/data/models/remote_settings/remote_settings_model.dart';
import 'package:elios_app/initializer.dart';

import '../../../core/utils/app_logger_util.dart';

class RemoteSettingsRepository {
  // Get register map (available fields)
  Future<Either<String, RemoteSettingsModel>> getRegisterMap() async {
    try {
      final response = await networkRepository.get(
        url: AppUrls.getRegisterMap,
      );

      AppLogger.info('Register Map API Response: ${response.data}');

      if (!response.failed && response.data != null) {
        final status = response.data['status'] ?? response.data['success'];

        if (status == 'success' || status == true) {
          final model = RemoteSettingsModel.fromJson(response.data);
          AppLogger.info(
              'Parsed Register Map: ${model.totalFields} fields in ${model.sectionNames.length} sections');
          return right(model);
        }
      }

      // Handle error response
      String errorMessage = 'Failed to fetch register map';
      if (response.data != null && response.data is Map) {
        final data = response.data as Map<String, dynamic>;
        errorMessage = data['message']?.toString() ??
            data['error']?.toString() ??
            errorMessage;
      }

      return left(errorMessage);
    } catch (e, stackTrace) {
      AppLogger.info('ERROR in getRegisterMap: $e');
      AppLogger.info('Stack trace: $stackTrace');
      return left('Error: ${e.toString()}');
    }
  }

  // Get values for specific device
  Future<Either<String, RemoteSettingsModel>> getRemoteSettingsValues({
    required String serialNumber,
    required String memberId,
    String? registers, // Optional: specific registers to read
  }) async {
    try {
      String url;
      if (registers != null && registers.isNotEmpty) {
        url = '/modbus/$serialNumber/read';
      } else {
        url = '/modbus/register-map';
      }

      final queryParams = <String, dynamic>{};
      if (registers != null && registers.isNotEmpty) {
        queryParams['registers'] = registers;
      }

      AppLogger.info('Remote Settings Request URL: $url');
      AppLogger.info('Remote Settings Query Params: $queryParams');

      final response = await networkRepository.get(
        url: url,
        extraQuery: queryParams,
      );

      AppLogger.info('Remote Settings Values API Response: ${response.data}');

      if (!response.failed && response.data != null) {
        // Check for success status
        final status = response.data['status'] ?? response.data['success'];

        if (status == 'success' || status == true) {
          final model = RemoteSettingsModel.fromJson(response.data);
          AppLogger.info('Parsed Remote Settings: ${model.totalFields} fields');
          return right(model);
        }
      }

      // Handle error response
      String errorMessage = 'Failed to fetch remote settings';

      if (response.data != null && response.data is Map) {
        final data = response.data as Map<String, dynamic>;
        errorMessage = data['message']?.toString() ??
            data['error']?.toString() ??
            errorMessage;
      }

      return left(errorMessage);
    } catch (e, stackTrace) {
      AppLogger.info('ERROR in getRemoteSettingsValues: $e');
      AppLogger.info('Stack trace: $stackTrace');
      return left('Error: ${e.toString()}');
    }
  }

  // Update register values
  Future<Either<String, bool>> setRemoteSettings({
    required String serialNumber,
    required String memberId,
    required Map<String, dynamic>
        registers, // e.g., {"5002": 5200, "5003": 4800}
  }) async {
    try {
      // Fixed: Use serialNumber in URL instead of hardcoded 'sn'
      // final url = '/modbus/$serialNumber/$memberId/write';
      final url = '/modbus/$serialNumber/write';

      // Ensure keys are strings and values are integers
      final Map<String, int> formattedRegisters = {};
      registers.forEach((key, value) {
        final stringKey = key.toString(); // Ensure key is string
        final intValue = value is int
            ? value
            : (value is double ? value.toInt() : int.parse(value.toString()));
        formattedRegisters[stringKey] = intValue;
      });

      final requestBody = {
        'registers': formattedRegisters,
      };

      AppLogger.info('═══════════════════════════════════════');
      AppLogger.info('Set Remote Settings Request');
      AppLogger.info('URL: $url');
      AppLogger.info('Body: $requestBody');
      AppLogger.info(
          'Registers Keys (String): ${formattedRegisters.keys.toList()}');
      AppLogger.info(
          'Registers Values (int): ${formattedRegisters.values.toList()}');
      AppLogger.info(
          'Registers Types: ${formattedRegisters.map((k, v) => MapEntry(k, "${k.runtimeType} => ${v.runtimeType}"))}');
      AppLogger.info('═══════════════════════════════════════');

      final response = await networkRepository.post(
        url: url,
        data: requestBody,
      );

      AppLogger.info('═══════════════════════════════════════');
      AppLogger.info('Set Remote Settings Response');
      AppLogger.info('Failed: ${response.failed}');
      AppLogger.info('Success: ${response.success}');
      AppLogger.info('Status Code: ${response.data?['statusCode'] ?? 'N/A'}');
      AppLogger.info('Data: ${response.data}');
      AppLogger.info('Message: ${response.message}');
      AppLogger.info('═══════════════════════════════════════');

      if (!response.failed && response.data != null) {
        final status = response.data['status'] ?? response.data['success'];

        if (status == 'success' || status == true) {
          // Check for nested error in the 'data' object (e.g. Modbus rejected)
          if (response.data['data'] != null && response.data['data'] is Map) {
            final innerData = response.data['data'] as Map<String, dynamic>;
            if (innerData['status'] == false) {
              final innerMessage = innerData['message']?.toString() ?? 'Modbus command rejected';
              AppLogger.info('❌ Modbus Error: $innerMessage');
              return left(innerMessage);
            }
          }
          
          AppLogger.info('✅ Remote Settings Updated Successfully');
          return right(true);
        }
      }

      // Handle error response
      String errorMessage = 'Failed to update remote settings';
      if (response.data != null && response.data is Map) {
        final data = response.data as Map<String, dynamic>;
        errorMessage = data['message']?.toString() ??
            data['error']?.toString() ??
            data['msg']?.toString() ??
            errorMessage;
      } else {
        errorMessage =
            response.message.isNotEmpty ? response.message : errorMessage;
      }

      AppLogger.info('❌ Error: $errorMessage');
      return left(errorMessage);
    } catch (e, stackTrace) {
      AppLogger.info('ERROR in setRemoteSettings: $e');
      AppLogger.info('Stack trace: $stackTrace');
      return left('Error: ${e.toString()}');
    }
  }
}
