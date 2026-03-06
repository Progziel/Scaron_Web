import 'package:elios_app/core/utils/null_safety_util.dart';

class PlantManagementModel {
  String? id;
  String? createdAt;
  String? customerId;
  String? installerId;
  String? name;
  String? plantType;
  num? capacity;
  String? region;
  int? locationId;
  num? tariff;
  String? timeZone;
  String? address;
  String? currency;
  String? installationDate;
  String? gridConnectionType;
  String? gridConnectionDate;
  String? notes;
  String? imagesNotes;
  String? plantProfile;
  double? latitude;
  double? longitude;
  List<String>? plantImage;
  bool? notifyCustomer;
  String? autoID;
  String? customerEmail;
  // String? tariffType;
  Customer? customer;
  Installer? installer;

  PlantManagementModel({
    this.id,
    this.createdAt,
    this.customerId,
    this.installerId,
    this.name,
    this.plantType,
    this.capacity,
    this.region,
    this.locationId,
    this.customerEmail,
    this.autoID,
    this.tariff,
    this.timeZone,
    this.address,
    this.currency,
    this.installationDate,
    this.gridConnectionType,
    this.gridConnectionDate,
    this.notes,
    this.imagesNotes,
    this.plantProfile,
    this.latitude,
    this.longitude,
    this.plantImage,
    this.notifyCustomer,
    this.customer,
    this.installer,

    // this.tariffType,
  });
  factory PlantManagementModel.fromJson(Map<String, dynamic> json) {
    return PlantManagementModel(
      id: asSafeString(json['id']),
      createdAt: asSafeString(json['createdAt']),
      customerId: asSafeString(json['customerId']),
      installerId: asSafeString(json['installerId']),
      name: asSafeString(json['name']),
      plantType: asSafeString(json['plantType']),
      capacity: asSafeNum(json['capacity']),
      region: asSafeString(json['region']),
      locationId: asSafeInt(json['locationId']),
      tariff: asSafeNum(json['tariff']),
      timeZone: asSafeString(json['timeZone']),
      address: asSafeString(json['address']),
      currency: asSafeString(json['currency']),
      installationDate: asSafeString(json['installationDate']),
      gridConnectionType: asSafeString(json['gridConnectionType']),
      gridConnectionDate: asSafeString(json['gridConnectionDate']),
      notes: asSafeString(json['notes']),
      autoID: asSafeString(json['AutoID'] ?? json['AutoId']),
      customerEmail: asSafeString(json['CustomerEmail']),
      imagesNotes: asSafeString(json['imagesNotes']),
      plantProfile: asSafeString(json['plantProfile']),
      latitude: asSafeDouble(json['latitude']),
      longitude: asSafeDouble(json['longitude']),
      plantImage: (json['plantImage'] as List<dynamic>?)
          ?.where((e) => e != null && e.toString() != 'null')
          .map((e) => e.toString())
          .toList(),
      notifyCustomer: asSafeBool(json['notifyCustomer']) ?? false,
      customer:
          json['customer'] != null ? Customer.fromJson(json['customer']) : null,
      installer: json['installer'] != null
          ? Installer.fromJson(json['installer'])
          : null,
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'capacity': capacity,
      'region': region,
      'latitude': latitude,
      'longitude': longitude,
      'tariff': tariff,
      'plantType': plantType,
      'timeZone': timeZone,
      'address': address,
      'currency': currency,
      'installationDate': installationDate,
      'gridConnectionType': gridConnectionType,
      'gridConnectionDate': gridConnectionDate,
      'notes': notes,
      'imagesNotes': imagesNotes,
      'plantImage': plantImage,
      'plantProfile': plantProfile,
      'customerId': customerId,
      'installerId': installerId,
      'notifyCustomer': notifyCustomer ?? false,
      // 'AutoID': autoID,
      // 'CustomerEmail': customerEmail,
      // 'tariffType': tariffType,
    };
  }

  Map<String, dynamic> toUpdateJson() {
    return {
      // 'id': id,
      'name': name,
      'capacity': capacity,
      'region': region,
      'latitude': latitude,
      'longitude': longitude,
      'tariff': tariff,
      'plantType': plantType,
      'timeZone': timeZone,
      'address': address,
      'currency': currency,
      'installationDate': installationDate,
      'gridConnectionType': gridConnectionType,
      'gridConnectionDate': gridConnectionDate,
      'notes': notes,
      'imagesNotes': imagesNotes,
      'plantImage': plantImage,
      'plantProfile': plantProfile,
      // 'customerId': customerId,
      // 'installerId': installerId,
      // 'notifyCustomer': notifyCustomer,
      'AutoID': autoID?.toString() ?? "",
      // 'CustomerEmail': customerEmail,
      // 'tariffType': tariffType,
    };
  }

  PlantManagementModel copyWith({
    String? id,
    String? createdAt,
    String? customerId,
    String? installerId,
    String? name,
    String? plantType,
    num? capacity,
    String? region,
    int? locationId,
    num? tariff,
    String? timeZone,
    String? address,
    String? currency,
    String? installationDate,
    String? gridConnectionType,
    String? gridConnectionDate,
    String? notes,
    String? imagesNotes,
    String? plantProfile,
    double? latitude,
    double? longitude,
    List<String>? plantImage,
    bool? notifyCustomer,
    String? autoID,
    String? customerEmail,
    // String? tariffType,
  }) {
    return PlantManagementModel(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      customerId: customerId ?? this.customerId,
      installerId: installerId ?? this.installerId,
      name: name ?? this.name,
      plantType: plantType ?? this.plantType,
      capacity: capacity ?? this.capacity,
      region: region ?? this.region,
      locationId: locationId ?? this.locationId,
      tariff: tariff ?? this.tariff,
      timeZone: timeZone ?? this.timeZone,
      address: address ?? this.address,
      currency: currency ?? this.currency,
      installationDate: installationDate ?? this.installationDate,
      gridConnectionType: gridConnectionType ?? this.gridConnectionType,
      gridConnectionDate: gridConnectionDate ?? this.gridConnectionDate,
      notes: notes ?? this.notes,
      imagesNotes: imagesNotes ?? this.imagesNotes,
      plantProfile: plantProfile ?? this.plantProfile,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      plantImage: plantImage ?? this.plantImage,
      notifyCustomer: notifyCustomer ?? this.notifyCustomer,
      autoID: autoID ?? this.autoID,
      customerEmail: customerEmail ?? this.customerEmail,
      // tariffType: tariffType ?? this.tariffType,
    );
  }
}

extension PlantManagementModelValidation on PlantManagementModel {
  (bool, String) validate() {
    if (name == null || name!.isEmpty) {
      return (false, "Plant name is required");
    }
    if (plantType == null || plantType!.isEmpty) {
      return (false, "Plant type is required");
    }
    if (capacity == null) {
      return (false, "Capacity is required");
    }
    if (region == null || region!.isEmpty) {
      return (false, "Region is required");
    }
    if (tariff == null) {
      return (false, "Tariff is required");
    }
    if (timeZone == null || timeZone!.isEmpty) {
      return (false, "Time zone is required");
    }
    if (address == null || address!.isEmpty) {
      return (false, "Address is required");
    }
    if (currency == null || currency!.isEmpty) {
      return (false, "Currency is required");
    }
    if (installationDate == null || installationDate!.isEmpty) {
      return (false, "Installation date is required");
    }
    if (gridConnectionType == null || gridConnectionType!.isEmpty) {
      return (false, "Grid connection type is required");
    }
    if (gridConnectionDate == null || gridConnectionDate!.isEmpty) {
      return (false, "Grid connection date is required");
    }
    if (notes == null || notes!.isEmpty) {
      return (false, "Notes are required");
    }
    if (customerId == null || customerId!.isEmpty) {
      return (false, "Customer is required");
    }
    if (installerId == null || installerId!.isEmpty) {
      return (false, "Installer is required");
    }
    return (true, "");
  }
}

class Customer {
  String id;
  String email;
  String role;
  String fullName;
  String phoneNumber;
  String parentId;
  bool isActive;
  String address;
  String? imageUrl;
  bool tfaEnabled;
  Customer({
    required this.id,
    required this.email,
    required this.role,
    required this.fullName,
    required this.phoneNumber,
    required this.parentId,
    required this.isActive,
    required this.address,
    this.imageUrl,
    required this.tfaEnabled,
  });
  factory Customer.fromJson(Map<String, dynamic> json) {
    return Customer(
      id: json['id'],
      email: json['email'],
      role: json['role'],
      fullName: json['fullName'],
      phoneNumber: json['phoneNumber'],
      parentId: json['parentId'],
      isActive: json['IsActive'],
      address: json['address'],
      imageUrl: json['imageUrl'],
      tfaEnabled: json['TFA_enabled'],
    );
  }
}

class Installer {
  String id;
  String email;
  String role;
  String fullName;
  String phoneNumber;
  String parentId;
  bool isActive;
  String? address;
  String imageUrl;
  bool tfaEnabled;
  Installer({
    required this.id,
    required this.email,
    required this.role,
    required this.fullName,
    required this.phoneNumber,
    required this.parentId,
    required this.isActive,
    this.address,
    required this.imageUrl,
    required this.tfaEnabled,
  });
  factory Installer.fromJson(Map<String, dynamic> json) {
    return Installer(
      id: json['id'],
      email: json['email'],
      role: json['role'],
      fullName: json['fullName'],
      phoneNumber: json['phoneNumber'],
      parentId: json['parentId'],
      isActive: json['IsActive'],
      address: json['address'],
      imageUrl: json['imageUrl'],
      tfaEnabled: json['TFA_enabled'],
    );
  }
}
