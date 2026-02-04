import '../model/users.dart';

class UsersResponse {
  final bool success;
  final String message;
  final List<Users> users;

  UsersResponse({
    required this.success,
    required this.message,
    required this.users,
  });

  factory UsersResponse.fromJson(Map<String, dynamic> json) {
    return UsersResponse(
      success: json['success'],
      message: json['message'],
      users: (json['users'] as List)
          .map((user) => Users.fromJson(user))
          .toList(),
    );
  }
}