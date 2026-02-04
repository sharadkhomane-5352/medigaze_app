class AddTaskResponse {
  final bool success;
  final String message;

  AddTaskResponse({
    required this.success,
    required this.message,
  });

  factory AddTaskResponse.fromJson(Map<String, dynamic> json) {
    return AddTaskResponse(
      success: json['success'] == true,
      message: json['message'] ?? '',
    );
  }
}
