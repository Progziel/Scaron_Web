class NetworkResponse {
  bool success;
  String message;
  dynamic data;
  bool failed;

  NetworkResponse({
    this.data,
    this.failed = false,
    this.message = "",
    this.success = false,
  });

  // Factory constructor for third-party responses
  factory NetworkResponse.fromThirdParty({
    required dynamic data,
    bool success = true,
    String message = "",
    bool failed = false,
  }) {
    return NetworkResponse(
      data: data,
      success: success,
      message: message,
      failed: failed,
    );
  }

  @override
  String toString() => message;
}
