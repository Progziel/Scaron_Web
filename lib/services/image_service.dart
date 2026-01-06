import 'dart:developer';

import 'package:elios_app/core/translation/string_keys.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

class AppImageService {
  static const fileExtensions = [
    StringKeys.pdf,
    StringKeys.doc,
    StringKeys.docx,
    StringKeys.xls,
    StringKeys.xlsx
  ];
  static const maxFileSize = 1.5 * 1024 * 1024;

  Future<Uint8List?> pickSingleFile(
      {required BuildContext context, bool isFile = false}) async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      allowMultiple: false,
      type: FileType.custom,
      allowedExtensions: [
        'jpg',
        'jpeg',
        'png',
        if (isFile) ...fileExtensions,
      ],
    );

    if (result != null) {
      var file = result.files.single;
      final bytes = file.bytes;
      if (bytes == null) return null;

      // final selectedFile = File(file.path!);
      // if (await selectedFile.length() > maxFileSize) {
      //   if (context.mounted) {
      //     showCustomSnackbar(
      //         context: context,
      //         message: "File is too large. Max allowed size is 1.5MB.");
      //   }
      //   return null;
      // }

      return bytes;
    }
    return null;
  }

  Future<List<Uint8List?>> pickMultipleFiles(
      {required BuildContext context, bool isFile = false}) async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        allowMultiple: true,
        type: FileType.custom,
        allowedExtensions: [
          'jpg',
          'jpeg',
          'png',
          if (isFile) ...fileExtensions,
        ],
      );

      if (result != null) {
        final bytes = result.files
            .where((file) => file.bytes != null)
            .map((file) => file.bytes)
            .toList();

        // for (var file in files) {
        //   if (await file.length() > maxFileSize) {
        //     if (context.mounted) {
        //       showCustomSnackbar(
        //           context: context,
        //           message:
        //               "One or more files are too large. Limit is 1.5MB each.");
        //     }
        //     return null;
        //   }
        // }

        return bytes;
      }
      return [];
    } catch (e) {
      log('Error selecting multiple files: $e');
      return [];
    }
  }
}
