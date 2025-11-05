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

      print('═══════════════════════════════════════');
      print('📊 Fetching Device Report');
      print('Request Body: $requestBody');
      print('═══════════════════════════════════════');

      final response = await networkRepository.post(
        url: AppUrls.getDeviceReport,
        data: requestBody,
      );

      print('═══════════════════════════════════════');
      print('📥 Device Report API Response');
      print('═══════════════════════════════════════');
      print('Full Response: ${response.data}');
      print('Response Type: ${response.data.runtimeType}');
      print('═══════════════════════════════════════');

      if (!response.failed && response.data != null) {
        final data = response.data as Map<String, dynamic>;
        
        print('📋 Response Status: ${data['status']}');
        print('📋 Response Message: ${data['message'] ?? 'N/A'}');
        
        if (data['status'] == 'success' && data['data'] != null) {
          final reportData = data['data'];
          print('📊 Report Data Type: ${reportData.runtimeType}');
          print('📊 Report Data: $reportData');
          
          if (reportData is List) {
            print('📊 Total Entries: ${reportData.length}');
            final reportList = reportData
                .map((item) {
                  print('📄 Parsing entry: $item');
                  return DeviceReportModel.fromJson(item as Map<String, dynamic>);
                })
                .toList();
            
            print('═══════════════════════════════════════');
            print('✅ Successfully parsed ${reportList.length} report entries');
            print('═══════════════════════════════════════');
            
            // Print each report entry details
            for (var i = 0; i < reportList.length; i++) {
              print('📄 Report Entry ${i + 1}:');
              print('   ${reportList[i].toString()}');
            }
            
            return right(reportList);
          } else {
            print('⚠️ Data is not a List, it is: ${reportData.runtimeType}');
          }
        } else {
          print('❌ API returned status: ${data['status']}');
          print('❌ Error message: ${data['message'] ?? 'No message'}');
        }
      } else {
        print('❌ API call failed');
        print('❌ Failed flag: ${response.failed}');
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

