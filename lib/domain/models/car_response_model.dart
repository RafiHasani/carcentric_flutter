class ApiResponseModel {
  final dynamic data;
  final int? statusCode;
  final String? message;
  final String? error;

  const ApiResponseModel({
    this.data,
    this.statusCode,
    this.message,
    this.error,
  });

  factory ApiResponseModel.fromJson(Map<String, dynamic> json) {
    return ApiResponseModel(
      data: json['data'],
      statusCode: json['statusCode'],
      message: json['message'],
      error: json['error'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': data,
      'statusCode': statusCode,
      'message': message,
      'error': error,
    };
  }
}
