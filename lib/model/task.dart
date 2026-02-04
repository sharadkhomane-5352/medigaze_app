class Task {
  final int id;
  final int taskId;
  final String title;
  final String categoryType;
  final String description;

  /// Can be "" or null
  final String? patientId;

  /// Can be "NA" or null
  final String? patientName;

  final String startDate;
  final String dueDate;
  final String priority;
  final String assignedToShort;
  final String assignedToFull;
  final String assignedBy;
  final String status;
  final String dbUpdate;

  Task({
    required this.id,
    required this.taskId,
    required this.title,
    required this.categoryType,
    required this.description,
    this.patientId,
    this.patientName,
    required this.startDate,
    required this.dueDate,
    required this.priority,
    required this.assignedToShort,
    required this.assignedToFull,
    required this.assignedBy,
    required this.status,
    required this.dbUpdate,
  });

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'],
      taskId: json['task_id'],
      title: json['title'] ?? '',
      categoryType: json['category_type'] ?? '',
      description: json['description'] ?? '',

      // ✅ Keep raw value, just trim
      patientId: json['patient_id']?.toString().trim(),

      // ✅ DO NOT convert to null here
      patientName: json['patient_name']?.toString().trim(),

      startDate: json['start_date'] ?? '',
      dueDate: json['due_date'] ?? '',
      priority: json['priority'] ?? '',
      assignedToShort: json['assigned_to_short'] ?? '',
      assignedToFull: json['assigned_to_full'] ?? '',
      assignedBy: json['assigned_by'] ?? '',
      status: json['status'] ?? '',
      dbUpdate: json['db_update'] ?? '',
    );
  }

}
