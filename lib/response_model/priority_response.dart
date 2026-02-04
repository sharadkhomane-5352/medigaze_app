import '../model/priority.dart';

class PriorityResponse {
  final bool success;
  final String message;
  final List<Priority> priorities;

  PriorityResponse({
    required this.success,
    required this.message,
    required this.priorities,
  });

  factory PriorityResponse.fromJson(Map<String, dynamic> json) {
    return PriorityResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      priorities: (json['priorities'] as List<dynamic>?)
          ?.map((e) => Priority.fromJson(e))
          .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'priorities': priorities.map((e) => e.toJson()).toList(),
    };
  }
}
