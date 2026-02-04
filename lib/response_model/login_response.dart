import 'package:medigaze_app/model/user.dart';

class LoginResponse {
  final bool status;
  final String message;
  final User? user;

  LoginResponse({
    required this.status,
    required this.message,
    this.user,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      status: json['status'] == true,
      message: json['message'] ?? '',
      user: json['user'] != null
          ? User.fromJson(json['user'])
          : null,
    );
  }
}
