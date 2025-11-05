import 'package:dartz/dartz.dart';
import 'package:elios_app/core/constants/app_urls.dart';
import 'package:elios_app/data/models/reporting/device_report_model.dart';
import 'package:elios_app/initializer.dart';

import '../../../core/utils/app_logger_util.dart';

class ReportingRepository {

  /// Get list of device serial numbers
  Future<Either<String, List<String>>> getDeviceSNList() async {
    try {
      final response = await networkRepository.get(
        url: AppUrls.getDeviceSNList,
      );

       AppLogger.info('Device SN List Response: ${response.data}');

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
       AppLogger.info('Error fetching device SN list: $e');
       AppLogger.info('Stack trace: $stackTrace');
      return left('Error: ${e.toString()}');
    }
  }

  /// Get device report by serial number, date, and type
  /// 
  /// Parameters:
  /// - sn: Serial number of the device
  /// - date: Date format depends on type:
  ///   - 'day': 'yyyy-mm-dd' (e.g., '2025-09-15')
  ///   - 'month': 'yyyy-mm' (e.g., '2025-09')
  ///   - 'year': 'yyyy' (e.g., '2025')
  /// - type: Report type ('day', 'month', or 'year')
  /// - page: Page number for pagination (default: 1)
  /// - pageSize: Number of items per page (default: 20)
  Future<Either<String, List<DeviceReportModel>>> getDeviceReport({
    required String sn,
    required String date,
    required String type,
    int page = 1,
    int pageSize = 20,
  }) async {
    try {
      final requestBody = {
        'sn': sn,
        'date': date,
        'type': type,
        'page': page.toString(),
        'pageSize': pageSize.toString(),
      };

       AppLogger.info('═══════════════════════════════════════');
       AppLogger.info('📊 Fetching Device Report');
       AppLogger.info('Request Body: $requestBody');
       AppLogger.info('═══════════════════════════════════════');

      final response = await networkRepository.post(
        url: AppUrls.getDeviceReport,
        data: requestBody,
      );

       AppLogger.info('═══════════════════════════════════════');
       AppLogger.info('📥 Device Report API Response');
       AppLogger.info('═══════════════════════════════════════');
       AppLogger.info('Full Response: ${response.data}');
       AppLogger.info('Response Type: ${response.data.runtimeType}');
       AppLogger.info('═══════════════════════════════════════');

      if (!response.failed && response.data != null) {
        final data = response.data as Map<String, dynamic>;
        
         AppLogger.info('📋 Response Status: ${data['status']}');
         AppLogger.info('📋 Response Message: ${data['message'] ?? 'N/A'}');
        
        if (data['status'] == 'success' && data['data'] != null) {
          final reportData = data['data'];
           AppLogger.info('📊 Report Data Type: ${reportData.runtimeType}');
           AppLogger.info('📊 Report Data: $reportData');
          
          if (reportData is List) {
             AppLogger.info('📊 Total Entries: ${reportData.length}');
            final reportList = reportData
                .map((item) {
                   AppLogger.info('📄 Parsing entry: $item');
                  return DeviceReportModel.fromJson(item as Map<String, dynamic>);
                })
                .toList();
            
             AppLogger.info('═══════════════════════════════════════');
             AppLogger.info('✅ Successfully parsed ${reportList.length} report entries');
             AppLogger.info('═══════════════════════════════════════');
            

            for (var i = 0; i < reportList.length; i++) {
               AppLogger.info('📄 Report Entry ${i + 1}:');
               AppLogger.info('   ${reportList[i].toString()}');
            }
            
            return right(reportList);
          } else {
             AppLogger.info('⚠️ Data is not a List, it is: ${reportData.runtimeType}');
          }
        } else {
           AppLogger.info('❌ API returned status: ${data['status']}');
           AppLogger.info('❌ Error message: ${data['message'] ?? 'No message'}');
        }
      } else {
         AppLogger.info('❌ API call failed');
         AppLogger.info('❌ Failed flag: ${response.failed}');
      }

      String errorMessage = 'Failed to fetch device report';
      if (response.data != null && response.data is Map) {
        final data = response.data as Map<String, dynamic>;
        errorMessage = data['message']?.toString() ?? 
                      data['error']?.toString() ?? 
                      errorMessage;
      }
      
       AppLogger.info('❌ Error: $errorMessage');
      return left(errorMessage);
    } catch (e, stackTrace) {
       AppLogger.info('❌ Exception fetching device report: $e');
       AppLogger.info('Stack trace: $stackTrace');
      return left('Error: ${e.toString()}');
    }
  }
}

