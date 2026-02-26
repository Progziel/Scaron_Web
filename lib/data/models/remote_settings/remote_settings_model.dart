import 'register_field_model.dart';

class RemoteSettingsModel {
  final String? serial;
  final Map<String, List<RegisterFieldModel>> sections;

  RemoteSettingsModel({
    this.serial,
    required this.sections,
  });

  factory RemoteSettingsModel.fromJson(Map<String, dynamic> json) {
    final Map<String, List<RegisterFieldModel>> parsedSections = {};

    // Handle both API response formats
    if (json.containsKey('data')) {
      final data = json['data'];

      // Check if it's from Get Values API (has serial and nested data)
      if (data is Map && data.containsKey('data') && data['data'] is Map) {
        final String? serial = data['serial']?.toString();
        final sectionsData = data['data'] as Map<String, dynamic>;

        sectionsData.forEach((sectionName, sectionFields) {
          if (sectionFields is Map) {
            final List<RegisterFieldModel> fields = [];
            (sectionFields as Map<String, dynamic>)
                .forEach((fieldName, fieldData) {
              if (fieldData is Map) {
                fields.add(RegisterFieldModel.fromValueJson(
                  fieldName,
                  fieldData as Map<String, dynamic>,
                ));
              }
            });
            parsedSections[sectionName] = fields;
          }
        });

        return RemoteSettingsModel(
          serial: serial,
          sections: parsedSections,
        );
      }

      // Check if it's from Read Fields API (has sections with arrays)
      if (data is Map && data.containsKey('sections')) {
        final sectionsData = data['sections'] as Map<String, dynamic>;

        sectionsData.forEach((sectionName, fieldsList) {
          if (fieldsList is List) {
            final fields = fieldsList
                .map((field) =>
                    RegisterFieldModel.fromJson(field as Map<String, dynamic>))
                .toList();
            parsedSections[sectionName] = fields;
          }
        });

        return RemoteSettingsModel(
          serial: null,
          sections: parsedSections,
        );
      }
    }

    return RemoteSettingsModel(
      serial: null,
      sections: {},
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> sectionsJson = {};

    sections.forEach((sectionName, fields) {
      sectionsJson[sectionName] = fields.map((f) => f.toJson()).toList();
    });

    return {
      if (serial != null) 'serial': serial,
      'sections': sectionsJson,
    };
  }

  List<String> get sectionNames => sections.keys.toList();

  List<RegisterFieldModel> getFieldsForSection(String sectionName) {
    return sections[sectionName] ?? [];
  }

  List<RegisterFieldModel> get allWritableFields {
    final List<RegisterFieldModel> writableFields = [];
    sections.values.forEach((fields) {
      writableFields.addAll(fields.where((f) => f.isWritable));
    });
    return writableFields;
  }

  int get totalFields {
    return sections.values.fold(0, (sum, fields) => sum + fields.length);
  }
}
