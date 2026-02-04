import 'package:elios_app/core/widgets/elios_dropdown.dart';
import 'package:elios_app/core/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:elios_app/data/models/remote_settings/register_field_model.dart';
import '../../../../core/utils/app_logger_util.dart';

class RemoteSettingsSectionContent extends StatefulWidget {
  final String sectionName;
  final List<RegisterFieldModel> fields;
  final bool isLoadingRead;
  final bool isLoadingSet;
  final Function(Map<String, dynamic>) onUpdate;
  final VoidCallback onRead;

  const RemoteSettingsSectionContent({
    super.key,
    required this.sectionName,
    required this.fields,
    required this.isLoadingRead,
    required this.isLoadingSet,
    required this.onUpdate,
    required this.onRead,
  });

  @override
  State<RemoteSettingsSectionContent> createState() =>
      _RemoteSettingsSectionContentState();
}

class _RemoteSettingsSectionContentState
    extends State<RemoteSettingsSectionContent> {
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
    if (oldWidget.sectionName != widget.sectionName ||
        oldWidget.fields != widget.fields) {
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
                ...widget.fields
                    .map((field) => _buildFieldCard(field))
                    .toList(),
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
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: (widget.isLoadingRead || widget.isLoadingSet)
                        ? null
                        : widget.onRead,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue[600],
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: widget.isLoadingRead
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                                color: Colors.white, strokeWidth: 2),
                          )
                        : const Text(
                            'Read',
                            style: TextStyle(fontSize: 16, color: Colors.white),
                          ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: (widget.isLoadingRead || widget.isLoadingSet)
                        ? null
                        : _handleUpdate,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: widget.isLoadingSet
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                                color: Colors.white, strokeWidth: 2),
                          )
                        : const Text(
                            'Set',
                            style: TextStyle(fontSize: 16, color: Colors.white),
                          ),
                  ),
                ),
              ],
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
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: field.isReadOnly
                        ? Colors.grey[300]
                        : Colors.orange[100],
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    field.readWrite,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: field.isReadOnly
                          ? Colors.grey[700]
                          : Colors.orange[900],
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
    String displayValue = field.value?.toString() ?? 'N/A';

    // If it's an enum, show the label
    if (field.options != null && field.value != null) {
      final valueStr = field.value.toString();
      // Check if value is already a label in options
      final isLabel = field.options!.values.any((v) => v == valueStr);
      if (isLabel) {
        displayValue = valueStr;
      } else {
        // Value is likely the key
        displayValue = field.options![valueStr] ?? valueStr;
      }
    }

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
              displayValue,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          if (field.unit.isNotEmpty && field.unit != 'enum')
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
    // 1. Dropdown for Enum Fields (Using EliosDropdown)
    if (field.options != null && field.options!.isNotEmpty) {
      String? currentKey;
      final val = field.value?.toString();

      if (val != null) {
        if (field.options!.containsKey(val)) {
          currentKey = val;
        } else {
          final entry = field.options!.entries.firstWhere(
            (e) => e.value == val,
            orElse: () => const MapEntry('', ''),
          );
          if (entry.key.isNotEmpty) currentKey = entry.key;
        }
      }

      if (_modifiedValues.containsKey(field.register)) {
        currentKey = _modifiedValues[field.register].toString();
      }

      return EliosDropdown<String>(
        items: field.options!.keys.toList(),
        selectedItem: currentKey,
        hintText: 'Select ${field.field}',
        fillColor: Colors.white, // Based on user request/image
        getLabel: (key) => field.options![key] ?? key,
        selectedItemStyle: const TextStyle(color: Colors.black87, fontSize: 16),
        onItemSelected: (value) {
          if (value != null) {
            setState(() {
              _modifiedValues[field.register] = num.tryParse(value) ?? value;
            });
          }
        },
        // Custom styling for white text as requested
        decoration: InputDecoration(
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey[300]!),
          ),
          filled: true,
          fillColor: Colors.white,
        ),
      );
    }

    // 2. Range Validation for Numeric Fields
    return TextFormField(
      controller: _controllers[field.register],
      decoration: InputDecoration(
        border: const OutlineInputBorder(),
        suffixText: field.unit,
        helperText: field.range != null
            ? 'Range: [${field.range!.min}, ${field.range!.max}]'
            : null,
        hintText: 'Enter value',
        filled: true,
        fillColor: Colors.white,
      ),
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      autovalidateMode: AutovalidateMode.onUserInteraction,
      validator: (value) {
        if (value == null || value.isEmpty) return null;
        if (field.range == null) return null;
        final n = num.tryParse(value);
        if (n == null) return 'Invalid number';
        if (n < field.range!.min || n > field.range!.max) {
          return 'Value must be between ${field.range!.min} and ${field.range!.max}';
        }
        return null;
      },
      onChanged: (value) {
        if (value.isNotEmpty) {
          final parsedValue = num.tryParse(value);
          if (parsedValue != null) {
            if (field.range != null) {
              if (parsedValue >= field.range!.min &&
                  parsedValue <= field.range!.max) {
                _updateModifiedValue(field.register, parsedValue);
              } else {
                _modifiedValues.remove(field.register);
              }
            } else {
              _updateModifiedValue(field.register, parsedValue);
            }
          }
        } else {
          _modifiedValues.remove(field.register);
        }
      },
    );
  }

  void _updateModifiedValue(String register, num value) {
    if (value % 1 == 0) {
      _modifiedValues[register] = value.toInt();
    } else {
      _modifiedValues[register] = value;
    }
  }
}
