class Appointment {
  final int id;
  final int appointmentId;
  final String appointmentDate;
  final String patientId;
  final String name;
  final String email;
  final int countryCode;
  final String phone;
  final String gender;
  final String age;
  final String status;
  final String address;
  final String country;
  final String state;
  final String city;
  final String dbUpdate;

  Appointment({
    required this.id,
    required this.appointmentId,
    required this.appointmentDate,
    required this.patientId,
    required this.name,
    required this.email,
    required this.countryCode,
    required this.phone,
    required this.gender,
    required this.age,
    required this.status,
    required this.address,
    required this.country,
    required this.state,
    required this.city,
    required this.dbUpdate,
  });

  factory Appointment.fromJson(Map<String, dynamic> json) {
    return Appointment(
      id: json['id'],
      appointmentId: json['appointment_id'],
      appointmentDate: json['appointment_date'],
      patientId: json['patient_id'],
      name: json['name'],
      email: json['email'],
      countryCode: json['country_code'],
      phone: json['phone'],
      gender: json['gender'],
      age: json['age'],
      status: json['status'],
      address: json['address'],
      country: json['country'],
      state: json['state'],
      city: json['city'],
      dbUpdate: json['db_update'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'appointment_id': appointmentId,
      'appointment_date': appointmentDate,
      'patient_id': patientId,
      'name': name,
      'email': email,
      'country_code': countryCode,
      'phone': phone,
      'gender': gender,
      'age': age,
      'status': status,
      'address': address,
      'country': country,
      'state': state,
      'city': city,
      'db_update': dbUpdate,
    };
  }
}