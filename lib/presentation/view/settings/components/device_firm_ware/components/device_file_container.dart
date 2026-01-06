// presentation/screens/settings/device_firmware/components/device_file_container.dart
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

import '../../../../../../core/styles/app_styles.dart';
import '../../../../../../core/translation/string_keys.dart';
import '../../../../../../core/utils/app_logger_util.dart';

class DeviceFileContainer extends StatefulWidget {
  
  final Function(Uint8List? bytes, String? name) onFileSelected;
  final Uint8List? initialBytes;
  final String? initialName;
  final double? height;
  final double? width;

  const DeviceFileContainer({
    super.key,
    required this.onFileSelected,
    this.initialBytes,
    this.initialName,
    this.height = 150,
    this.width,
  });

  @override
  State<DeviceFileContainer> createState() => _DeviceFileContainerState();                                                                                                                                                                                                                                                                  
}

class _DeviceFileContainerState extends State<DeviceFileContainer> {
  Uint8List? _bytes;
  String? _name;
  bool _dragOver = false;

  @override
  void initState() {
    super.initState();
    _bytes = widget.initialBytes;
    _name = widget.initialName;
  }

  @override
  void didUpdateWidget(covariant DeviceFileContainer old) {
    super.didUpdateWidget(old);
    if (widget.initialBytes != old.initialBytes ||
        widget.initialName != old.initialName) {
      setState(() {
        _bytes = widget.initialBytes;
        _name = widget.initialName;
      });
    }
  }

  Future<void> _pickFile() async {
    try {
      // Use ONLY ONE picker
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: [
          'jpg',
          'jpeg',
          'png',
          'pdf',
          'doc',
          'docx',
          'xls',
          'xlsx',
          'ppt',
          'pptx',
        ],
        allowMultiple: false,
      );

      if (result != null && result.files.isNotEmpty) {
        final file = result.files.single;
        final bytes = file.bytes;
        final name = file.name;

        if (bytes == null) {
          AppLogger.error('File bytes are null (web only supports bytes)');
          return;
        }

        setState(() {
          _bytes = bytes;
          _name = name;
        });

        widget.onFileSelected(_bytes, _name);
      }
    } catch (e) {
      AppLogger.error('Error picking file: $e');
    }
  }

  void _clear() {
    setState(() {
      _bytes = null;
      _name = null;
    });
    widget.onFileSelected(null, null);
  }

  Widget _empty() => Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.grey.shade400, width: 2),
            ),
            child: Icon(Icons.add, size: 25, color: Colors.grey.shade600),
          ),
          const SizedBox(height: 8),
          Text(StringKeys.uploadYourFile, style: AppStyles.body()),
        ],
      );

  Widget _preview() {
    if (_bytes == null) return _empty();

    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade300, width: 1),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(11),
            child: _isImage(_name!)
                ? Image.memory(
                    _bytes!,
                    width: double.infinity,
                    height: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => _icon(_name!),
                  )
                : _icon(_name!),
          ),
        ),
        Positioned(
          top: 4,
          right: 4,
          child: GestureDetector(
            onTap: _clear,
            child: Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: Colors.red.shade500,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: const Icon(Icons.close, size: 16, color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }

  Widget _icon(String name) {
    final ext = name.split('.').last.toLowerCase();
    IconData icon;
    Color color;
    switch (ext) {
      case 'pdf':
        icon = Icons.picture_as_pdf;
        color = Colors.red;
        break;
      case 'doc':
      case 'docx':
        icon = Icons.description;
        color = Colors.blue;
        break;
      case 'xls':
      case 'xlsx':
        icon = Icons.table_chart;
        color = Colors.green;
        break;
      case 'ppt':
      case 'pptx':
        icon = Icons.slideshow;
        color = Colors.orange;
        break;
      default:
        icon = Icons.insert_drive_file;
        color = Colors.grey;
    }

    return Container(
      width: double.infinity,
      height: double.infinity,
      color: Colors.grey.shade50,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 40, color: color),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Text(
              name,
              style: TextStyle(fontSize: 10, color: Colors.grey.shade700),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  bool _isImage(String name) {
    final ext = name.split('.').last.toLowerCase();
    return ['jpg', 'jpeg', 'png', 'gif', 'bmp', 'webp'].contains(ext);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: widget.height,
      width: widget.width ?? double.infinity,
      decoration: BoxDecoration(
        border: Border.all(
          color: _dragOver ? Colors.amber.shade400 : Colors.grey.shade300,
          width: _dragOver ? 2 : 1,
        ),
        borderRadius: BorderRadius.circular(16),
        color: _dragOver
            ? Colors.amber.shade50
            : Colors.grey.shade50.withOpacity(0.3),
      ),
      child: GestureDetector(
        onTap: _bytes == null ? _pickFile : null,
        child: _preview(),
      ),
    );
  }
}
