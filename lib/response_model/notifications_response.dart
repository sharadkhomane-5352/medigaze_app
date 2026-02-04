import 'package:medigaze_app/model/notification_item.dart';

class NotificationsResponse {
  final bool success;
  final String message;
  final List<NotificationItem> notifications;

  NotificationsResponse({
    required this.success,
    required this.message,
    required this.notifications,
  });

  factory NotificationsResponse.fromJson(Map<String, dynamic> json) {
    return NotificationsResponse(
      success: json['success'] as bool,
      message: json['message'] as String,
      notifications: (json['notifications'] as List<dynamic>)
          .map((e) => NotificationItem.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'notifications': notifications.map((e) => e.toJson()).toList(),
    };
  }
}