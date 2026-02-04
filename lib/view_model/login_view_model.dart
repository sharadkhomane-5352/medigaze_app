import 'package:flutter/material.dart';
import 'package:medigaze_app/response_model/login_response.dart';
import 'package:medigaze_app/utils/api_service.dart';

class LoginViewModel extends ChangeNotifier {

final ApiService _authService = ApiService();
  
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  LoginResponse? _response;
  LoginResponse? get response => _response;

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    try {
      _response = await _authService.login(email, password);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }
}
