import 'package:dartz/dartz.dart';
import 'package:elios_app/core/constants/app_urls.dart';
import 'package:elios_app/data/models/reporting/device_report_model.dart';
import 'package:elios_app/initializer.dart';

class ReportingRepository {

  /// Get list of device serial numbers
  Future<Either<String, List<String>>> getDeviceSNList() async {
    try {
      final response = await networkRepository.get(
        url: AppUrls.getDeviceSNList,
      );

      print('Device SN List Response: ${response.data}');

      if (!response.failed && response.data != null) {
        final data = response.data as Map<String, dynamic>;
        
        if (data['status'] == 'success' && data['data'] != null) {
          final snList = (data['data'] as List)
              .map((sn) => sn.toString())
              .toList();
          return right(snList);
        }
      }

      return left('Failed to fetch device SN list');
    } catch (e, stackTrace) {
      print('Error fetching device SN list: $e');
      print('Stack trace: $stackTrace');
      return left('Error: ${e.toString()}');
    }
  }

  /// Get device report by serial number, date, and type
  /// 
  /// Parameters:
  /// - sn: Serial number of the device
  /// - date: Date in format '2025-09-15'
  /// - type: Report type ('day', 'month', or 'year')
  Future<Either<String, List<DeviceReportModel>>> getDeviceReport({
    required String sn,
    required String date,
    required String type,
  }) async {
    try {
      final requestBody = {
        'sn': sn,
        'date': date,
        'type': type,
      };

      print('═══════════════════════════════════════');
      print('📊 Fetching Device Report');
      print('Request Body: $requestBody');
      print('═══════════════════════════════════════');

      final response = await networkRepository.post(
        url: AppUrls.getDeviceReport,
        data: requestBody,
      );

      print('Device Report Response: ${response.data}');

      if (!response.failed && response.data != null) {
        final data = response.data as Map<String, dynamic>;
        
        if (data['status'] == 'success' && data['data'] != null) {
          final reportList = (data['data'] as List)
              .map((item) => DeviceReportModel.fromJson(item as Map<String, dynamic>))
              .toList();
          
          print('✅ Successfully parsed ${reportList.length} report entries');
          return right(reportList);
        }
      }

      String errorMessage = 'Failed to fetch device report';
      if (response.data != null && response.data is Map) {
        final data = response.data as Map<String, dynamic>;
        errorMessage = data['message']?.toString() ?? 
                      data['error']?.toString() ?? 
                      errorMessage;
      }
      
      print('❌ Error: $errorMessage');
      return left(errorMessage);
    } catch (e, stackTrace) {
      print('❌ Exception fetching device report: $e');
      print('Stack trace: $stackTrace');
      return left('Error: ${e.toString()}');
    }
  }
}

