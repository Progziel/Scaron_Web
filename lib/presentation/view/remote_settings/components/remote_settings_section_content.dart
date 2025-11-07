import 'package:elios_app/core/utils/utils.dart';
import 'package:elios_app/data/models/remote_settings/register_field_model.dart';
import 'package:flutter/material.dart';

import '../../../../core/utils/app_logger_util.dart';

class RemoteSettingsSectionContent extends StatefulWidget {
  final String sectionName;
  final List<RegisterFieldModel> fields;
  final bool isLoading;
  final Function(Map<String, dynamic>) onUpdate;

  const RemoteSettingsSectionContent({
    super.key,
    required this.sectionName,
    required this.fields,
    required this.isLoading,
    required this.onUpdate,
  });

  @override
  State<RemoteSettingsSectionContent> createState() => _RemoteSettingsSectionContentState();
}

class _RemoteSettingsSectionContentState extends State<RemoteSettingsSectionContent> {
  final Map<String, TextEditingController> _controllers = {};
  final Map<String, dynamic> _modifiedValues = {};

  @override
  void initState() {
    super.initState();
    _initializeControllers();
  }

  @override
  void didUpdateWidget(RemoteSettingsSectionContent oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.sectionName != widget.sectionName || oldWidget.fields != widget.fields) {
      _disposeControllers();
      _initializeControllers();
    }
  }

  void _initializeControllers() {
    for (var field in widget.fields) {
      if (field.isWritable) {
        _controllers[field.register] = TextEditingController(
          text: field.value?.toString() ?? '',
        );
      }
    }
  }

  void _disposeControllers() {
    for (var controller in _controllers.values) {
      controller.dispose();
    }
    _controllers.clear();
    _modifiedValues.clear();
  }

  @override
  void dispose() {
    _disposeControllers();
    super.dispose();
  }

  void _handleUpdate() {
    if (_modifiedValues.isEmpty) {
      showCustomSnackbar(context: context, message: 'No changes to save');
      // ScaffoldMessenger.of(context).showSnackBar(
      //   const SnackBar(
      //     content: Text('No changes to save'),
      //     backgroundColor: Colors.orange,
      //   ),
      // );
      return;
    }

    // Show what's being sent
     AppLogger.info('═══════════════════════════════════════');
     AppLogger.info('📤 Sending Update from UI');
     AppLogger.info('Modified Values: $_modifiedValues');
     AppLogger.info('Number of changes: ${_modifiedValues.length}');
    _modifiedValues.forEach((key, value) {
       AppLogger.info('  $key => $value (${value.runtimeType})');
    });
     AppLogger.info('═══════════════════════════════════════');

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Updating ${_modifiedValues.length} register(s)...'),
        duration: const Duration(seconds: 2),
      ),
    );

    widget.onUpdate(_modifiedValues);
    _modifiedValues.clear();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.fields.isEmpty) {
      return const Center(
        child: Text('No fields available for this section'),
      );
    }

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.sectionName,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 16),
                ...widget.fields.map((field) => _buildFieldCard(field)).toList(),
              ],
            ),
          ),
        ),
        if (widget.fields.any((f) => f.isWritable))
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 4,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: widget.isLoading ? null : _handleUpdate,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: widget.isLoading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                      )
                    : const Text(
                        'Update',
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildFieldCard(RegisterFieldModel field) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      color: Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        field.field,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Register: ${field.register} | Unit: ${field.unit}',
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: field.isReadOnly ? Colors.grey[300] : Colors.orange[100],
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    field.readWrite,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: field.isReadOnly ? Colors.grey[700] : Colors.orange[900],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (field.isReadOnly)
              _buildReadOnlyField(field)
            else
              _buildEditableField(field),
          ],
        ),
      ),
    );
  }

  Widget _buildReadOnlyField(RegisterFieldModel field) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              field.value?.toString() ?? 'N/A',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Text(
            field.unit,
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEditableField(RegisterFieldModel field) {
    return TextFormField(
      controller: _controllers[field.register],
      decoration: InputDecoration(
        border: const OutlineInputBorder(),
        suffixText: field.unit,
        hintText: 'Enter value',
      ),
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      onChanged: (value) {
        if (value.isNotEmpty) {
          final parsedValue = num.tryParse(value);
          if (parsedValue != null) {
            // Convert to int if it's a whole number, otherwise keep as double
            if (parsedValue % 1 == 0) {
              _modifiedValues[field.register] = parsedValue.toInt();
            } else {
              _modifiedValues[field.register] = parsedValue;
            }
          }
        } else {
          _modifiedValues.remove(field.register);
        }
      },
    );
  }
}

