String? asSafeString(dynamic value) {
  if (value == null || value == 'null') return null;
  return value.toString();
}

double? asSafeDouble(dynamic value) {
  if (value == null || value == 'null') return null;
  if (value is num) return value.toDouble();
  if (value is String) {
    final parsed = double.tryParse(value);
    return parsed;
  }
  return null;
}

int? asSafeInt(dynamic value) {
  if (value == null || value == 'null') return null;
  if (value is int) return value;
  if (value is String) return int.tryParse(value);
  return null;
}

num? asSafeNum(dynamic value) {
  if (value == null || value == 'null') return null;
  if (value is num) return value;
  if (value is String) return num.tryParse(value);
  return null;
}

bool? asSafeBool(dynamic value) {
  if (value == null || value == 'null') return null;
  if (value is bool) return value;
  if (value is String) {
    return value.toLowerCase() == 'true';
  }
  return null;
}
