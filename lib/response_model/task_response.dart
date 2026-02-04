import 'package:medigaze_app/model/task.dart';

class TasksResponse {
  final bool success;
  final String message;
  final List<Task> tasks;

  TasksResponse({
    required this.success,
    required this.message,
    required this.tasks,
  });

  factory TasksResponse.fromJson(Map<String, dynamic> json) {
    return TasksResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      tasks: (json['tasks'] as List? ?? [])
          .map((e) => Task.fromJson(e))
          .toList(),
    );
  }
}
