class SessionModel {
  String? sessionId;
  String? deviceInfo;
  String? location;
  String? lastActive;
  String? userAgent;
  List<SessionModel>? sessions; // List of sessions for the nested response

  SessionModel({
    this.sessionId,
    this.deviceInfo,
    this.location,
    this.lastActive,
    this.userAgent,
    this.sessions,
  });

  factory SessionModel.fromJson(Map<String, dynamic> json) {
    // Check if the JSON contains the nested 'data' object with 'sessions'
    if (json.containsKey('data') &&
        json['data'] is Map &&
        json['data']['sessions'] is List) {
      return SessionModel(
        sessions: (json['data']['sessions'] as List<dynamic>)
            .map((item) => SessionModel.fromJson(item as Map<String, dynamic>))
            .toList(),
      );
    }
    // Handle individual session object
    return SessionModel(
      sessionId: json['sessionId'] as String?,
      deviceInfo: json['deviceInfo'] as String?,
      location: json['location'] as String?,
      lastActive: json['lastActive'] as String?,
      userAgent: json['userAgent'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'sessionId': sessionId,
      'deviceInfo': deviceInfo,
      'location': location,
      'lastActive': lastActive,
      'userAgent': userAgent,
      'sessions': sessions?.map((session) => session.toJson()).toList(),
    };
  }
}
