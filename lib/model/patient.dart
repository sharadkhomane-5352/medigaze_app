class Patient {
  final int id;
  final String patientId;
  final String name;
  final String? age;
  final String gender;
  final String registrationDate;
  final String? phone;
  final String? email;
  final String? address;
  final String dob;
  final String reference;
  final String? referenceName;
  final String picture;
  final String country;
  final String state;
  final String city;
  final String dbUpdate;

  Patient({
    required this.id,
    required this.patientId,
    required this.name,
    this.age,
    required this.gender,
    required this.registrationDate,
    this.phone,
    this.email,
    this.address,
    required this.dob,
    required this.reference,
    this.referenceName,
    required this.picture,
    required this.country,
    required this.state,
    required this.city,
    required this.dbUpdate,
  });

  factory Patient.fromJson(Map<String, dynamic> json) {
    return Patient(
      id: json['id'] as int,
      patientId: json['patient_id'] as String,
      name: json['name'] as String,
      age: json['age'] as String?,
      gender: json['gender'] as String,
      registrationDate: json['registration_date'] as String,
      phone: json['phone'] as String?,
      email: json['email'] as String?,
      address: json['address'] as String?,
      dob: json['dob'] as String,
      reference: json['reference'] as String,
      referenceName: json['reference_name'] as String?,
      picture: json['picture'] as String,
      country: json['country'] as String,
      state: json['state'] as String,
      city: json['city'] as String,
      dbUpdate: json['db_update'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'patient_id': patientId,
      'name': name,
      'age': age,
      'gender': gender,
      'registration_date': registrationDate,
      'phone': phone,
      'email': email,
      'address': address,
      'dob': dob,
      'reference': reference,
      'reference_name': referenceName,
      'picture': picture,
      'country': country,
      'state': state,
      'city': city,
      'db_update': dbUpdate,
    };
  }
}