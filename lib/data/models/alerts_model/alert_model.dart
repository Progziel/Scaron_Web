class AlertDataModel {
  final int totalErrorNum;
  final int totalResolvedNum;
  final int totalCriticalNum;
  final List<AlertModel> infoerror;

  AlertDataModel({
    required this.totalErrorNum,
    required this.totalResolvedNum,
    required this.totalCriticalNum,
    required this.infoerror,
  });

  factory AlertDataModel.fromJson(Map<String, dynamic> json) {
    return AlertDataModel(
      totalErrorNum: json['total_error_num'] as int? ?? 0,
      totalResolvedNum: json['totalResolvedNum'] as int? ?? 0,
      totalCriticalNum: json['totalCriticalNum'] as int? ?? 0,
      infoerror: (json['infoerror'] as List<dynamic>?)
              ?.map((item) => AlertModel.fromJson(item as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'total_error_num': totalErrorNum,
      'totalResolvedNum': totalResolvedNum,
      'totalCriticalNum': totalCriticalNum,
      'infoerror': infoerror.map((item) => item.toJson()).toList(),
    };
  }
}

class AlertModel {
  final String modelName;
  final String goodsName;
  final String memberID;
  final String goodsID;
  final String time;
  final String errorCode;
  final String status;
  final String? plantName;
  final String? plantId;
  final String? plantProfile;

  AlertModel({
    required this.modelName,
    required this.goodsName,
    required this.memberID,
    required this.goodsID,
    required this.time,
    required this.errorCode,
    required this.status,
    this.plantName,
    this.plantId,
    this.plantProfile,
  });

  factory AlertModel.fromJson(Map<String, dynamic> json) {
    return AlertModel(
      modelName: json['ModelName'] as String? ?? '',
      goodsName: json['GoodsName'] as String? ?? '',
      memberID: json['MemberID'] as String? ?? '',
      goodsID: json['GoodsID'] as String? ?? '',
      time: json['Time'] as String? ?? '',
      errorCode: json['ErrorCode'] as String? ?? '',
      status: json['status'] as String? ?? '',
      plantName: json['plantName'] as String?,
      plantId: json['plantId'] as String?,
      plantProfile: json['plantProfile'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'ModelName': modelName,
      'GoodsName': goodsName,
      'MemberID': memberID,
      'GoodsID': goodsID,
      'Time': time,
      'ErrorCode': errorCode,
      'status': status,
      'plantName': plantName,
      'plantId': plantId,
      'plantProfile': plantProfile,
    };
  }
}
