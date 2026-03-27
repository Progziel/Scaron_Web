import 'package:dartz/dartz.dart';
import 'package:elios_app/core/constants/app_urls.dart';
import 'package:elios_app/data/models/reporting/device_report_model.dart';
import 'package:elios_app/initializer.dart';
import 'package:flutter/foundation.dart';
import '../../../core/utils/app_logger_util.dart';
import 'dart:convert';
import 'package:elios_app/core/constants/app_constants.dart';
import 'package:http/http.dart' as http;
import 'package:universal_html/html.dart' as html;
import 'package:file_picker/file_picker.dart';
import 'dart:io' as io;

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
          final snList =
              (data['data'] as List).map((sn) => sn.toString()).toList();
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

      final response = await networkRepository.post(
        url: AppUrls.getDeviceReport,
        data: requestBody,
      );

      if (!response.failed && response.data != null) {
        final data = response.data as Map<String, dynamic>;

        if (data['status'] == 'success' && data['data'] != null) {
          final reportData = data['data'];
          AppLogger.info('📊 Report Data Type: ${reportData.runtimeType}');
          AppLogger.info('📊 Report Data: $reportData');

          if (reportData is List) {
            AppLogger.info('📊 Total Entries: ${reportData.length}');
            final reportList = reportData.map((item) {
              AppLogger.info('📄 Parsing entry: $item');
              return DeviceReportModel.fromJson(
                  item as Map<String, dynamic>, type);
            }).toList();

            for (var i = 0; i < reportList.length; i++) {
              AppLogger.info('📄 Report Entry ${i + 1}:');
              AppLogger.info('   ${reportList[i].toString()}');
            }

            return right(reportList);
          } else {
            AppLogger.info(
                '⚠️ Data is not a List, it is: ${reportData.runtimeType}');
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

  Future<Either<String, Uint8List>> exportReport({
    required String sn,
    required String date,
    required String type,
  }) async {
    try {
      final response = await networkRepository.post(
        url: AppUrls.exportReport,
        data: {
          "sn": sn,
          "type": type,
          "date": date,
        },
      );

      if (!response.failed) {
        // Return the bytes from response
        return right(response as Uint8List);
      }
      return left(response.message);
    } catch (e) {
      return left('Failed to export report: $e');
    }
  }

//export report
// 2. DOWNLOAD CSV FILE FOR WEB
  Future<void> downloadReportCSV({
    required String sn,
    required String date,
    required String type,
  }) async {
    try {
      // Get token from storage

      // Build URL with query parameters
      final url = Uri.parse('$baseUrl${AppUrls.exportReport}').replace(
        queryParameters: {
          'sn': sn,
          'date': date,
          'type': type,
        },
      );

      AppLogger.info('📡 Calling API: $url');

      final response = await http.get(
        url,
        headers: {
          "Authorization": "Bearer ${localStorage.getBearerToken()}",
          "Accept": "text/csv",
        },
      );

      AppLogger.info('📊 Response Status: ${response.statusCode}');
      AppLogger.info(
          '📊 Response Content-Type: ${response.headers['content-type']}');

      if (response.statusCode == 200) {
        // Get CSV as string from response body
        final csvString = response.body;

        AppLogger.info('✅ CSV data received: ${csvString.length} characters');
        AppLogger.info(
            '✅ First 100 chars: ${csvString.substring(0, csvString.length > 100 ? 100 : csvString.length)}');

        // Convert string to UTF-8 bytes
        final bytes = utf8.encode(csvString);

        final fileName = 'report_${sn}_$date.csv';

        if (kIsWeb) {
            final blob = html.Blob([bytes], 'text/csv;charset=utf-8');
            final downloadUrl = html.Url.createObjectUrlFromBlob(blob);

            final anchor = html.AnchorElement(href: downloadUrl)
              ..setAttribute("download", fileName)
              ..style.display = 'none';

            html.document.body?.append(anchor);
            anchor.click();
            anchor.remove();

            html.Url.revokeObjectUrl(downloadUrl);
            AppLogger.info('✅ Report downloaded successfully on Web: $fileName');
        } else {
            String? outputFile = await FilePicker.platform.saveFile(
                dialogTitle: 'Save Report CSV',
                fileName: fileName,
                type: FileType.custom,
                allowedExtensions: ['csv'],
            );
            
            if (outputFile != null) {
                final io.File file = io.File(outputFile);
                await file.writeAsBytes(bytes);
                AppLogger.info('✅ Report downloaded successfully locally to: $outputFile');
            } else {
                AppLogger.info('⚠️ Download cancelled by the user');
            }
        }
      } else {
        AppLogger.error(
            '❌ Failed to download report. Status: ${response.statusCode}');
        AppLogger.error('❌ Response: ${response.body}');
        throw Exception('Failed to download report: ${response.statusCode}');
      }
    } catch (e) {
      AppLogger.error('❌ Download error: $e');
      throw Exception('Download error: $e');
    }
  }
}
