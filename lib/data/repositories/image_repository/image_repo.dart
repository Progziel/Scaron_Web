import 'package:dio/dio.dart' as dio;
import 'package:elios_app/core/constants/app_urls.dart';
import 'package:http_parser/http_parser.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/utils/app_logger_util.dart';
import 'dart:async';
import 'dart:typed_data';

class ImagePickRepository {
  final _dio = dio.Dio();
  final _progressController = StreamController<String>.broadcast();

  Stream<String> get progressStream => _progressController.stream;

  Future<List<String>> uploadImages({
    required List<String> filePaths,
    required List<Uint8List> fileBytes,
  }) async {
    try {
      final url = '$apiUrl${AppUrls.uploadImage}';
      final formData = dio.FormData();

      for (int i = 0; i < filePaths.length; i++) {
        final path = filePaths[i];
        final extension = path.split('.').last.toLowerCase();
        String? mimeType;
        String? subType;

        switch (extension) {
          case 'jpeg':
          case 'jpg':
            mimeType = 'image';
            subType = 'jpeg';
            break;
          case 'png':
            mimeType = 'image';
            subType = 'png';
            break;
          case 'gif':
            mimeType = 'image';
            subType = 'gif';
            break;
          case 'webp':
            mimeType = 'image';
            subType = 'webp';
            break;
          case 'heic':
            mimeType = 'image';
            subType = 'heic';
            break;
        }

        if (mimeType != null && subType != null && i < fileBytes.length) {
          final multipartFile = dio.MultipartFile.fromBytes(
            fileBytes[i],
            filename: path,
            contentType: MediaType(mimeType, subType),
          );
          formData.files.add(MapEntry('files', multipartFile));
        }
      }

      final response = await _dio.post(
        url,
        data: formData,
        onReceiveProgress: (count, total) {
          AppLogger.info("Received Count: $count, Total: $total");
        },
        onSendProgress: (count, total) {
          AppLogger.info("Send Count: $count, Total: $total");
          double percentage = (count / total) * 100;
          if (percentage > 98) {
            percentage = 99;
          }
          _progressController.add(percentage.toStringAsFixed(0));
        },
        options: dio.Options(
          headers: {
            'Content-Type': 'multipart/form-data',
          },
        ),
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['status'] == true) {
          AppLogger.success('Upload successful');
          AppLogger.success(data['urls']);
          return List<String>.from(data['urls']);
        } else {
          throw Exception('Upload failed: ${data['message']}');
        }
      } else {
        throw Exception('Failed with status code: ${response.statusCode}');
      }
    } catch (e) {
      AppLogger.error('Upload Error: $e');
      rethrow;
    } finally {
      _progressController.add('0');
    }
  }

  void dispose() {
    _progressController.close();
  }
}
