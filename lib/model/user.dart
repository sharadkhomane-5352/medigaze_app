class User {
  final int id;
  final int admin_id;
  final String name;
  final String email;
  final String phone;
  final int countryCode;
  final String address;
  final String specialization;
  final String qualifications;
  final String photo;

  User({
    required this.id,
    required this.admin_id,
    required this.name,
    required this.email,
    required this.phone,
    required this.countryCode,
    required this.address,
    required this.specialization,
    required this.qualifications,
    required this.photo,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? 0,
      admin_id: json['admin_id'] ?? 0,
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      countryCode: json['countryCode'] ?? 0,
      address: json['address'] ?? '',
      specialization: json['specialization'] ?? '',
      qualifications: json['qualifications'] ?? '',
      photo: json['photo'] ?? '',
    );
  }
  Map<String, dynamic> toJson() => {
    'id': id,
    'admin_id': admin_id,
    'name': name,
    'email': email,
    'phone': phone,
    'countryCode': countryCode,
    'address': address,
    'specialization': specialization,
    'qualifications': qualifications,
    'photo': photo,
  };

}
