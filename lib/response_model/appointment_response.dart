import 'package:medigaze_app/model/appointment.dart';

class AppointmentResponse {
  final bool success;
  final String message;
  final List<Appointment> appointments;

  AppointmentResponse({
    required this.success,
    required this.message,
    required this.appointments,
  });

  factory AppointmentResponse.fromJson(Map<String, dynamic> json) {
    return AppointmentResponse(
      success: json['success'],
      message: json['message'],
      appointments: (json['appointments'] as List)
          .map((e) => Appointment.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'appointments': appointments.map((e) => e.toJson()).toList(),
    };
  }
}