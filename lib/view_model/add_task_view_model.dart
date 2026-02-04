import 'package:flutter/material.dart';
import 'package:medigaze_app/response_model/change_password_response.dart';
import 'package:medigaze_app/utils/api_service.dart';

import '../response_model/add_task_response.dart';

class AddTaskViewModel extends ChangeNotifier {
  final ApiService _authService = ApiService();

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  AddTaskResponse? _response;

  AddTaskResponse? get response => _response;

  Future<bool> addTask(
      int userId,
      String taskType,
      String taskName,
      String description,
      String startDate,
      String dueDate,
      String patient,
      String priority,
      String users,
  ) async {
    _isLoading = true;
    _response = null;
    notifyListeners();

    try {
      final result = await _authService.addTask(
        userId,
        taskType,
        taskName,
        description,
        startDate,
        dueDate,
        patient,
        priority,
        users,
      );

      _response = result;

      if (result != null && result.success == true) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      debugPrint("Add Task  Error: $e");
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
