import 'package:dartz/dartz.dart';
import 'package:elios_app/core/constants/app_urls.dart';
import 'package:elios_app/data/models/remote_settings/remote_settings_model.dart';
import 'package:elios_app/initializer.dart';

class RemoteSettingsRepository {
  // Get register map (available fields)
  Future<Either<String, RemoteSettingsModel>> getRegisterMap() async {
    try {
      final response = await networkRepository.get(
        url: AppUrls.getRegisterMap,
      );

      print('Register Map API Response: ${response.data}');

      if (!response.failed && response.data != null) {
        final status = response.data['status'] ?? response.data['success'];
        
        if (status == 'success' || status == true) {
          final model = RemoteSettingsModel.fromJson(response.data);
          print('Parsed Register Map: ${model.totalFields} fields in ${model.sectionNames.length} sections');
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
      print('ERROR in getRegisterMap: $e');
      print('Stack trace: $stackTrace');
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
      // Fixed: Use serialNumber in URL instead of hardcoded 'sn'
      final url = '/modbus/$serialNumber/$memberId/read';
      
      final queryParams = <String, dynamic>{};
      if (registers != null && registers.isNotEmpty) {
        queryParams['registers'] = registers;
      }

      print('Remote Settings Request URL: $url');
      print('Remote Settings Query Params: $queryParams');

      final response = await networkRepository.get(
        url: url,
        extraQuery: queryParams,
      );

      print('Remote Settings Values API Response: ${response.data}');

      if (!response.failed && response.data != null) {
        // Check for success status
        final status = response.data['status'] ?? response.data['success'];
        
        if (status == 'success' || status == true) {
          final model = RemoteSettingsModel.fromJson(response.data);
          print('Parsed Remote Settings: ${model.totalFields} fields');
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
      print('ERROR in getRemoteSettingsValues: $e');
      print('Stack trace: $stackTrace');
      return left('Error: ${e.toString()}');
    }
  }

  // Update register values
  Future<Either<String, bool>> setRemoteSettings({
    required String serialNumber,
    required String memberId,
    required Map<String, dynamic> registers, // e.g., {"5002": 5200, "5003": 4800}
  }) async {
    try {
      // Fixed: Use serialNumber in URL instead of hardcoded 'sn'
      final url = '/modbus/$serialNumber/$memberId/write';

      // Ensure keys are strings and values are integers
      final Map<String, int> formattedRegisters = {};
      registers.forEach((key, value) {
        final stringKey = key.toString(); // Ensure key is string
        final intValue = value is int ? value : (value is double ? value.toInt() : int.parse(value.toString()));
        formattedRegisters[stringKey] = intValue;
      });

      final requestBody = {
        'registers': formattedRegisters,
      };

      print('═══════════════════════════════════════');
      print('Set Remote Settings Request');
      print('URL: $url');
      print('Body: $requestBody');
      print('Registers Keys (String): ${formattedRegisters.keys.toList()}');
      print('Registers Values (int): ${formattedRegisters.values.toList()}');
      print('Registers Types: ${formattedRegisters.map((k, v) => MapEntry(k, "${k.runtimeType} => ${v.runtimeType}"))}');
      print('═══════════════════════════════════════');

      final response = await networkRepository.post(
        url: url,
        data: requestBody,
      );

      print('═══════════════════════════════════════');
      print('Set Remote Settings Response');
      print('Failed: ${response.failed}');
      print('Success: ${response.success}');
      print('Status Code: ${response.data?['statusCode'] ?? 'N/A'}');
      print('Data: ${response.data}');
      print('Message: ${response.message}');
      print('═══════════════════════════════════════');

      if (!response.failed && response.data != null) {
        final status = response.data['status'] ?? response.data['success'];
        
        if (status == 'success' || status == true) {
          print('✅ Remote Settings Updated Successfully');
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
        errorMessage = response.message.isNotEmpty ? response.message : errorMessage;
      }

      print('❌ Error: $errorMessage');
      return left(errorMessage);
    } catch (e, stackTrace) {
      print('ERROR in setRemoteSettings: $e');
      print('Stack trace: $stackTrace');
      return left('Error: ${e.toString()}');
    }
  }
}

