class Users {
  final int id;
  final String shortTitle;
  final String title;
  final String name;
  final String email;
  final String phone;
  final String type;
  final String role;
  final String specialization;
  final String qualifications;
  final String description;
  final String dbAddDate;

  Users({
    required this.id,
    required this.shortTitle,
    required this.title,
    required this.name,
    required this.email,
    required this.phone,
    required this.type,
    required this.role,
    required this.specialization,
    required this.qualifications,
    required this.description,
    required this.dbAddDate,
  });

  factory Users.fromJson(Map<String, dynamic> json) {
    return Users(
      id: json['id'],
      shortTitle: json['short_title'],
      title: json['title'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      type: json['type'],
      role: json['role'],
      specialization: json['specialization'] ?? '',
      qualifications: json['qualifications'] ?? '',
      description: json['description'] ?? '',
      dbAddDate: json['db_add_date'],
    );
  }
}
