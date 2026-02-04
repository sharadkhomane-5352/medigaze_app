import '../model/patient.dart';

class PatientsResponse {
  final bool success;
  final String message;
  final List<Patient> patients;

  PatientsResponse({
    required this.success,
    required this.message,
    required this.patients,
  });

  factory PatientsResponse.fromJson(Map<String, dynamic> json) {
    return PatientsResponse(
      success: json['success'] as bool,
      message: json['message'] as String,
      patients: (json['patients'] as List<dynamic>)
          .map((e) => Patient.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'patients': patients.map((e) => e.toJson()).toList(),
    };
  }
}