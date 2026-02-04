class DashboardResult {
  final String appointmentText;
  final int appointmentCount;
  final String taskText;
  final int taskCount;
  final String patientText;
  final int patientCount;

  DashboardResult({
    required this.appointmentText,
    required this.appointmentCount,
    required this.taskText,
    required this.taskCount,
    required this.patientText,
    required this.patientCount,
  });

  factory DashboardResult.fromJson(Map<String, dynamic> json) {
    return DashboardResult(
      appointmentText: json['appointmentText'],
      appointmentCount: json['appointmentCount'],
      taskText: json['taskText'],
      taskCount: json['taskCount'],
      patientText: json['patientText'],
      patientCount: json['patientCount'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'appointmentText': appointmentText,
      'appointmentCount': appointmentCount,
      'taskText': taskText,
      'taskCount': taskCount,
      'patientText': patientText,
      'patientCount': patientCount,
    };
  }
}