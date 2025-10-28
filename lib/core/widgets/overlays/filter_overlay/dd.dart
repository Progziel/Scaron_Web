import 'package:elios_app/core/widgets/elios_dropdown.dart';
import 'package:elios_app/presentation/view/settings/components/profile_settings/components/settings_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// Enum for field types
enum FormFieldType {
  dropdown,
  textField,
  dateField,
  timeField,
  toggleButtons,
  rangeFields,
}

// Base class for form field configuration
abstract class FormFieldConfig {
  final String key;
  final String label;
  final bool isRequired;
  final int? flex;

  FormFieldConfig({
    required this.key,
    required this.label,
    this.isRequired = false,
    this.flex,
  });
}

// Dropdown field configuration
class DropdownFieldConfig<T> extends FormFieldConfig {
  final List<T> items;
  final String Function(T) getLabel;
  final T? selectedItem;
  final String? hintText;

  DropdownFieldConfig({
    required super.key,
    required super.label,
    required this.items,
    required this.getLabel,
    this.selectedItem,
    this.hintText,
    super.isRequired,
    super.flex,
  });
}

// Text field configuration
class TextFieldConfig extends FormFieldConfig {
  final String? value;
  final String? hint;
  final String? prefix;
  final String? suffixText;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final int maxLines;
  final bool readOnly;
  final bool obscureText;

  TextFieldConfig({
    required super.key,
    required super.label,
    this.value,
    this.hint,
    this.prefix,
    this.suffixText,
    this.keyboardType,
    this.inputFormatters,
    this.maxLines = 1,
    this.readOnly = false,
    this.obscureText = false,
    super.isRequired,
    super.flex,
  });
}

// Toggle buttons configuration
class ToggleButtonsConfig extends FormFieldConfig {
  final List<String> options;
  final String? selectedOption;

  ToggleButtonsConfig({
    required super.key,
    required super.label,
    required this.options,
    this.selectedOption,
    super.isRequired,
    super.flex,
  });
}

// Range fields configuration (Min/Max fields)
class RangeFieldsConfig extends FormFieldConfig {
  final String? minValue;
  final String? maxValue;
  final String minLabel;
  final String maxLabel;
  final String? minHint;
  final String? maxHint;
  final String? suffix;
  final TextInputType? keyboardType;

  RangeFieldsConfig({
    required super.key,
    required super.label,
    this.minValue,
    this.maxValue,
    this.minLabel = "Min",
    this.maxLabel = "Max",
    this.minHint,
    this.maxHint,
    this.suffix,
    this.keyboardType,
    super.isRequired,
    super.flex,
  });
}

// Form row configuration
class FormRowConfig {
  final List<FormFieldConfig> fields;
  final MainAxisAlignment mainAxisAlignment;
  final CrossAxisAlignment crossAxisAlignment;

  FormRowConfig({
    required this.fields,
    this.mainAxisAlignment = MainAxisAlignment.start,
    this.crossAxisAlignment = CrossAxisAlignment.start,
  });
}

// Dynamic form configuration
class DynamicFormConfig {
  final List<FormRowConfig> rows;
  final String? title;
  final String? resetButtonText;
  final String? applyButtonText;
  final VoidCallback? onReset;
  final VoidCallback? onApply;

  DynamicFormConfig({
    required this.rows,
    this.title,
    this.resetButtonText = "Reset",
    this.applyButtonText = "OK",
    this.onReset,
    this.onApply,
  });
}

// Dynamic Form Builder Widget
class DynamicFormBuilder extends StatefulWidget {
  final DynamicFormConfig config;
  final Function(String key, dynamic value) onFieldChanged;
  final Map<String, dynamic>? initialValues;

  const DynamicFormBuilder({
    super.key,
    required this.config,
    required this.onFieldChanged,
    this.initialValues,
  });

  @override
  State<DynamicFormBuilder> createState() => _DynamicFormBuilderState();
}

class _DynamicFormBuilderState extends State<DynamicFormBuilder> {
  late Map<String, dynamic> formData;
  late Map<String, TextEditingController> controllers;

  @override
  void initState() {
    super.initState();
    formData = Map<String, dynamic>.from(widget.initialValues ?? {});
    controllers = {};
    _initializeControllers();
  }

  void _initializeControllers() {
    for (final row in widget.config.rows) {
      for (final field in row.fields) {
        if (field is TextFieldConfig || field is RangeFieldsConfig) {
          if (field is TextFieldConfig) {
            controllers[field.key] = TextEditingController(text: field.value ?? formData[field.key]?.toString());
          } else if (field is RangeFieldsConfig) {
            controllers['${field.key}_min'] = TextEditingController(text: field.minValue ?? formData['${field.key}_min']?.toString());
            controllers['${field.key}_max'] = TextEditingController(text: field.maxValue ?? formData['${field.key}_max']?.toString());
          }
        }
      }
    }
  }

  @override
  void dispose() {
    controllers.values.forEach((controller) => controller.dispose());
    super.dispose();
  }

  Widget _buildField(FormFieldConfig fieldConfig) {
    return switch (fieldConfig) {
      DropdownFieldConfig config => _buildDropdownField(config),
      TextFieldConfig config => _buildTextField(config),
      ToggleButtonsConfig config => _buildToggleButtons(config),
      RangeFieldsConfig config => _buildRangeFields(config),
      _ => const SizedBox.shrink(),
    };
  }

  Widget _buildDropdownField(DropdownFieldConfig config) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          config.label,
          style: const TextStyle(
            fontSize: 16,
            color: Color(0xff4C535F),
          ),
        ),
        const SizedBox(height: 8),
        EliosDropdown(
          items: config.items,
          selectedItem: formData[config.key] ?? config.selectedItem,
          getLabel: config.getLabel,
          hintText: config.hintText,
          onItemSelected: (value) {
            setState(() {
              formData[config.key] = value;
            });
            widget.onFieldChanged(config.key, value);
          },
        ),
      ],
    );
  }

  Widget _buildTextField(TextFieldConfig config) {
    return SettingsTextField(
      label: config.label,
      value: config.value,
      hint: config.hint,
      prefix: config.prefix,
      suffixText: config.suffixText,
      keyboardType: config.keyboardType,
      inputFormatters: config.inputFormatters,
      maxLines: config.maxLines,
      readOnly: config.readOnly,
      obscureText: config.obscureText,
      controller: controllers[config.key],
      onChanged: (value) {
        formData[config.key] = value;
        widget.onFieldChanged(config.key, value);
      },
    );
  }

  Widget _buildToggleButtons(ToggleButtonsConfig config) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          config.label,
          style: const TextStyle(
            fontSize: 16,
            color: Color(0xff4C535F),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: config.options.map((option) {
            final isSelected = formData[config.key] == option || config.selectedOption == option;
            return Expanded(
              child: Padding(
                padding: EdgeInsets.only(right: option == config.options.last ? 0 : 8),
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      formData[config.key] = option;
                    });
                    widget.onFieldChanged(config.key, option);
                  },
                  child: Container(
                    height: 48,
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.orange : Colors.transparent,
                      border: Border.all(
                        color: isSelected ? Colors.orange : Colors.grey[300]!,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Text(
                        option,
                        style: TextStyle(
                          color: isSelected ? Colors.white : Colors.black87,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildRangeFields(RangeFieldsConfig config) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          config.label,
          style: const TextStyle(
            fontSize: 16,
            color: Color(0xff4C535F),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: SettingsTextField(
                label: config.minLabel,
                hint: config.minHint,
                suffixText: config.suffix,
                keyboardType: config.keyboardType,
                controller: controllers['${config.key}_min'],
                onChanged: (value) {
                  setState(() {
                    formData['${config.key}_min'] = value;
                  });
                  widget.onFieldChanged('${config.key}_min', value);
                },
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: SettingsTextField(
                label: config.maxLabel,
                hint: config.maxHint,
                suffixText: config.suffix,
                keyboardType: config.keyboardType,
                controller: controllers['${config.key}_max'],
                onChanged: (value) {
                  setState(() {
                    formData['${config.key}_max'] = value;
                  });
                  widget.onFieldChanged('${config.key}_max', value);
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          if (widget.config.title != null) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  widget.config.title!,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                if (widget.config.onReset != null)
                  TextButton(
                    onPressed: widget.config.onReset,
                    child: Text(
                      widget.config.resetButtonText!,
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 20),
          ],

          // Dynamic Form Fields
          ...widget.config.rows.map((row) {
            if (row.fields.length == 1) {
              // Single field in row
              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: _buildField(row.fields.first),
              );
            } else {
              // Multiple fields in row
              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Row(
                  mainAxisAlignment: row.mainAxisAlignment,
                  crossAxisAlignment: row.crossAxisAlignment,
                  children: row.fields.map((field) {
                    return field.flex != null
                        ? Expanded(
                            flex: field.flex!,
                            child: Padding(
                              padding: EdgeInsets.only(
                                right: field == row.fields.last ? 0 : 12,
                              ),
                              child: _buildField(field),
                            ),
                          )
                        : Padding(
                            padding: EdgeInsets.only(
                              right: field == row.fields.last ? 0 : 12,
                            ),
                            child: _buildField(field),
                          );
                  }).toList(),
                ),
              );
            }
          }).toList(),

          // Action Buttons
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
                child: const Text(
                  "Cancel",
                  style: TextStyle(color: Colors.grey),
                ),
              ),
              const SizedBox(width: 12),
              ElevatedButton(
                onPressed: widget.config.onApply,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  widget.config.applyButtonText!,
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// Usage Examples for your three filter types:

class AlertFilterConfig {
  static DynamicFormConfig getConfig({
    VoidCallback? onReset,
    VoidCallback? onApply,
    required List<String> alarmCodes,
  }) {
    return DynamicFormConfig(
      title: "Filter",
      onReset: onReset,
      onApply: onApply,
      rows: [
        FormRowConfig(fields: [
          DropdownFieldConfig<String>(
            key: "alarm_code",
            label: "Alarm Code",
            items: alarmCodes,
            getLabel: (item) => item,
            hintText: "Select code",
          ),
        ]),
        FormRowConfig(fields: [
          ToggleButtonsConfig(
            key: "working_state",
            label: "Working State",
            options: ["Alarm", "Normal"],
          ),
        ]),
        FormRowConfig(fields: [
          TextFieldConfig(
            key: "select_date",
            label: "Select Date",
            hint: "dd/mm/yyyy",
            keyboardType: TextInputType.datetime,
          ),
        ]),
        FormRowConfig(fields: [
          TextFieldConfig(
            key: "select_time_from",
            label: "Select Time",
            hint: "00:00",
            keyboardType: TextInputType.datetime,
            flex: 1,
          ),
          TextFieldConfig(
            key: "select_time_to",
            label: "",
            hint: "00:00",
            keyboardType: TextInputType.datetime,
            flex: 1,
          ),
        ]),
      ],
    );
  }
}

class PlantFilterConfig {
  static DynamicFormConfig getConfig({
    VoidCallback? onReset,
    VoidCallback? onApply,
    required List<String> locations,
    required List<String> statusOptions,
  }) {
    return DynamicFormConfig(
      title: "Filter",
      onReset: onReset,
      onApply: onApply,
      rows: [
        FormRowConfig(fields: [
          DropdownFieldConfig<String>(
            key: "location",
            label: "Location",
            items: locations,
            getLabel: (item) => item,
            hintText: "Select Location",
          ),
        ]),
        FormRowConfig(fields: [
          DropdownFieldConfig<String>(
            key: "status",
            label: "Status",
            items: statusOptions,
            getLabel: (item) => item,
            hintText: "Select",
          ),
        ]),
        FormRowConfig(fields: [
          RangeFieldsConfig(
            key: "capacity",
            label: "Capacity",
            suffix: "kWp",
            keyboardType: TextInputType.number,
          ),
        ]),
      ],
    );
  }
}

class DeviceFilterConfig {
  static DynamicFormConfig getConfig({
    VoidCallback? onReset,
    VoidCallback? onApply,
    required List<String> locations,
  }) {
    return DynamicFormConfig(
      title: "Filter",
      onReset: onReset,
      onApply: onApply,
      rows: [
        FormRowConfig(fields: [
          DropdownFieldConfig<String>(
            key: "location",
            label: "Location",
            items: locations,
            getLabel: (item) => item,
            hintText: "Select Location",
          ),
        ]),
        FormRowConfig(fields: [
          RangeFieldsConfig(
            key: "capacity",
            label: "Capacity",
            suffix: "kWp",
            keyboardType: TextInputType.number,
          ),
        ]),
      ],
    );
  }
}