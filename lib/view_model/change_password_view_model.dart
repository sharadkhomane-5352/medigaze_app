import 'package:flutter/material.dart';
import 'package:medigaze_app/response_model/change_password_response.dart';
import 'package:medigaze_app/utils/api_service.dart';

class ChangePasswordViewModel extends ChangeNotifier {
  final ApiService _authService = ApiService();

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  ChangePasswordResponse? _response;

  ChangePasswordResponse? get response => _response;

  Future<bool> changePassword(
    int userId,
    String password,
  ) async {
    _isLoading = true;
    _response = null;
    notifyListeners();

    try {
      final result = await _authService.changePassword(
        userId,
        password,
      );

      _response = result;

      if (result != null && result.success == true) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      debugPrint("Change Password Error: $e");
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
