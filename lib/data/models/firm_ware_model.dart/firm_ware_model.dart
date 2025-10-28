class FirmWareModel {
  final String? title;
  final String? version;
  final String? type;
  final String? releaseNotes;
  final String? file;

  FirmWareModel({
    this.title,
    this.version,
    this.type,
    this.releaseNotes,
    this.file,
  });

   factory FirmWareModel.fromJson(Map<String, dynamic> json) {
    return FirmWareModel(
      title: json['name'] as String?,
      version: json['version'] as String?,
      type: json['deviceType'] as String?,
      releaseNotes: json['releaseNote'] as String?,
      file: json['url'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': title,
      'version': version,
      'deviceType': type,
      'releaseNote': releaseNotes,
      'url': file,
    };
  }
  FirmWareModel copyWith({
    String? title,
    String? version,
    String? type,
    String? releaseNotes,
    String? file,
  }) {
    return FirmWareModel(
      title: title ?? this.title,
      version: version ?? this.version,
      type: type ?? this.type,
      releaseNotes: releaseNotes ?? this.releaseNotes,
      file: file ?? this.file,
    );
  }
}