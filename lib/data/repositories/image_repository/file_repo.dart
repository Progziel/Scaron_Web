// data/repositories/image_repository/file_repo.dart
import 'dart:async';
import 'dart:typed_data';

import 'package:dio/dio.dart' as dio;
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:http_parser/http_parser.dart';

import '../../../core/constants/app_urls.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/utils/app_logger_util.dart';

class FileUploadRepository {
  final _dio = dio.Dio();
  final _progressController = StreamController<String>.broadcast();

  Stream<String> get progressStream => _progressController.stream;

  Future<Uint8List?> _compressImage(Uint8List bytes) async {
    final result = await FlutterImageCompress.compressWithList(
      bytes,
      quality: 70,
      keepExif: false,
    );
    return result;
  }

  Future<Uint8List> _compressMedia(Uint8List bytes, String ext) async {
    final lower = ext.toLowerCase();
    if (['jpg', 'jpeg', 'png', 'heic', 'webp'].contains(lower)) {
      final compressed = await _compressImage(bytes);
      return compressed ?? bytes;
    }
    return bytes;
  }

  Future<List<String>> uploadFiles({
    required List<Uint8List> files,
    required List<String> fileNames,
  }) async {
    assert(files.length == fileNames.length);

    try {
      final url = '$apiUrl${AppUrls.uploadImage}';
      final formData = dio.FormData();

      for (var i = 0; i < files.length; i++) {
        final raw = files[i];
        final name = fileNames[i];
        final ext = name.split('.').last.toLowerCase();

        final bytes = await _compressMedia(raw, ext);

        String mime = 'application';
        String sub = 'octet-stream';
        switch (ext) {
          case 'jpeg':
          case 'jpg':
            mime = 'image';
            sub = 'jpeg';
            break;
          case 'png':
            mime = 'image';
            sub = 'png';
            break;
          case 'gif':
            mime = 'image';
            sub = 'gif';
            break;
          case 'webp':
            mime = 'image';
            sub = 'webp';
            break;
          case 'heic':
            mime = 'image';
            sub = 'heic';
            break;
          case 'pdf':
            mime = 'application';
            sub = 'pdf';
            break;
          case 'doc':
          case 'docx':
            mime = 'application';
            sub = 'msword';
            break;
        }

        final multipart = await dio.MultipartFile.fromBytes(
          bytes,
          filename: name,
          contentType: MediaType(mime, sub),
        );
        formData.files.add(MapEntry('files', multipart));
      }

      final response = await _dio.post(
        url,
        data: formData,
        onSendProgress: (sent, total) {
          final percent = (sent / total * 100).toStringAsFixed(0);
          _progressController.add(percent);
        },
        options: dio.Options(headers: {'Content-Type': 'multipart/form-data'}),
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['status'] == true) {
          AppLogger.success('Upload successful');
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

  void dispose() => _progressController.close();
}
