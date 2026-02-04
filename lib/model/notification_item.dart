class NotificationItem {
  final int id;
  final String title;
  final String type;
  final int patientId;
  final int subuserId;
  final int adminId;
  final int userId;
  final String status;
  final String dbUpdate;

  NotificationItem({
    required this.id,
    required this.title,
    required this.type,
    required this.patientId,
    required this.subuserId,
    required this.adminId,
    required this.userId,
    required this.status,
    required this.dbUpdate,
  });

  factory NotificationItem.fromJson(Map<String, dynamic> json) {
    return NotificationItem(
      id: json['id'] as int,
      title: json['title'] as String,
      type: json['type'] as String,
      patientId: json['patient_id'] as int,
      subuserId: json['subuser_id'] as int,
      adminId: json['admin_id'] as int,
      userId: json['user_id'] as int,
      status: json['status'] as String,
      dbUpdate: json['db_update'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'type': type,
      'patient_id': patientId,
      'subuser_id': subuserId,
      'admin_id': adminId,
      'user_id': userId,
      'status': status,
      'db_update': dbUpdate,
    };
  }
}
