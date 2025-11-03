class RegisterFieldModel {
  final String register;
  final String field;
  final String unit;
  final String readWrite;
  final dynamic value;
  final String? raw;
  final String? description;

  RegisterFieldModel({
    required this.register,
    required this.field,
    required this.unit,
    required this.readWrite,
    this.value,
    this.raw,
    this.description,
  });

  factory RegisterFieldModel.fromJson(Map<String, dynamic> json) {
    return RegisterFieldModel(
      register: json['register'] ?? json['reg'] ?? '',
      field: json['field'] ?? '',
      unit: json['unit'] ?? '',
      readWrite: json['readWrite'] ?? json['rw'] ?? '',
      value: json['value'],
      raw: json['raw']?.toString(),
      description: json['description'],
    );
  }

  // From nested value structure (Get Values API)
  factory RegisterFieldModel.fromValueJson(
    String fieldName,
    Map<String, dynamic> json,
  ) {
    return RegisterFieldModel(
      register: json['reg'] ?? '',
      field: fieldName,
      unit: json['unit'] ?? '',
      readWrite: json['rw'] ?? '',
      value: json['value'],
      raw: json['raw']?.toString(),
      description: null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'register': register,
      'field': field,
      'unit': unit,
      'readWrite': readWrite,
      'value': value,
      'raw': raw,
      if (description != null) 'description': description,
    };
  }

  bool get isReadOnly => readWrite.toUpperCase() == 'R';
  bool get isWritable => readWrite.toUpperCase().contains('W');

  RegisterFieldModel copyWith({
    String? register,
    String? field,
    String? unit,
    String? readWrite,
    dynamic value,
    String? raw,
    String? description,
  }) {
    return RegisterFieldModel(
      register: register ?? this.register,
      field: field ?? this.field,
      unit: unit ?? this.unit,
      readWrite: readWrite ?? this.readWrite,
      value: value ?? this.value,
      raw: raw ?? this.raw,
      description: description ?? this.description,
    );
  }
}

