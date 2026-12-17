class ApiResponse<T> {
  final String message;
  final bool success;
  final T? data;

  ApiResponse({
    required this.message,
    required this.success,
    required this.data,
  });

  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(dynamic data)? fromJsonT,
  ) {
    return ApiResponse<T>(
      message: json['message'] ?? '',
      success: json['success'] ?? false,
      data: json['data'] != null && fromJsonT != null
          ? fromJsonT(json['data'])
          : json['data'],
    );
  }
}
