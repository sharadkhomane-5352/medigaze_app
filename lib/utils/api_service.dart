import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:medigaze_app/model/appointment.dart';
import 'package:medigaze_app/model/dashboard_result.dart';
import 'package:medigaze_app/model/notification_item.dart';
import 'package:medigaze_app/model/task.dart';
import 'package:medigaze_app/model/patient.dart';
import 'package:medigaze_app/response_model/change_password_response.dart';
import 'package:medigaze_app/response_model/dashboard_count_response.dart';
import 'package:medigaze_app/response_model/login_response.dart';
import '../model/doctor.dart';
import '../model/priority.dart';
import '../model/users.dart';
import '../response_model/add_task_response.dart';
import '../response_model/delete_response.dart';
import '../utils/api_constants.dart';

class ApiService {
  Future<LoginResponse?> login(String email, String password) async {
    try {
      final uri = Uri.parse(
        "${ApiConstants.baseUrl}${ApiConstants.login}",
      ).replace(queryParameters: {"email": email, "password": password});

      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        return LoginResponse.fromJson(data);
      } else {
        return LoginResponse(
          status: false,
          message: "Server Error: ${response.statusCode}",
        );
      }
    } catch (e) {
      return LoginResponse(status: false, message: "Connection failed: $e");
    }
  }

  Future<List<Appointment>> getAppointments(int id, String filterValue, String aptmtDate) async {
    final String urlString =
        "${ApiConstants.baseUrl}${ApiConstants.getAppointments}?adminID=$id&filterValue=$filterValue&aptmtDate=$aptmtDate";

    final Uri uri = Uri.parse(urlString);

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);

      final List<dynamic> appointmentJson = data['appointments'] ?? [];

      return appointmentJson.map((json) => Appointment.fromJson(json)).toList();
    } else {
      return [];
    }
  }  

  Future<List<NotificationItem>> getNotifications(int id, String filterValue) async {
    final String urlString =
        "${ApiConstants.baseUrl}${ApiConstants.getNotifications}?adminID=$id&filterValue=$filterValue";

    final Uri uri = Uri.parse(urlString);

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);

      final List<dynamic> notificationsJson = data['notifications'] ?? [];

      return notificationsJson.map((json) => NotificationItem.fromJson(json)).toList();
    } else {
      return [];
    }
  }  

  Future<List<Task>> getTasks(int id, String filterValue) async {
    final String urlString =
        "${ApiConstants.baseUrl}${ApiConstants.getTasks}?userID=$id&adminID=$id&filterValue=$filterValue";

    final Uri uri = Uri.parse(urlString);

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);

      final List<dynamic> tasksJson = data['tasks'] ?? [];

      return tasksJson.map((json) => Task.fromJson(json)).toList();
    } else {
      return [];
    }
  } 

  Future<List<Patient>> getPatients(int id, String filterValue) async {
    final String urlString =
        "${ApiConstants.baseUrl}${ApiConstants.getPatients}?adminID=$id&filtervalue=$filterValue";

    final Uri uri = Uri.parse(urlString);

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);

      final List<dynamic> patientsJson = data['patients'] ?? [];

      return patientsJson.map((json) => Patient.fromJson(json)).toList();
    } else {
      return [];
    }
  }

  Future<List<Doctor>> getDoctors(int id, String filterValue) async {
    final String urlString =
        "${ApiConstants.baseUrl}${ApiConstants.getPatients}?adminID=$id&filtervalue=$filterValue";

    final Uri uri = Uri.parse(urlString);

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);

      final List<dynamic> patientsJson = data['patients'] ?? [];

      return patientsJson.map((json) => Doctor.fromJson(json)).toList();
    } else {
      return [];
    }
  }

  Future<List<Priority>> getPriorities(int id, String filterValue) async {
    final String urlString =
        "${ApiConstants.baseUrl}${ApiConstants.getPriorities}?adminID=$id&filtervalue=$filterValue";

    final Uri uri = Uri.parse(urlString);

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);

      final List<dynamic> prioritiesJson = data['priorities'] ?? [];

      return prioritiesJson.map((json) => Priority.fromJson(json)).toList();
    } else {
      return [];
    }
  }

  Future<List<Users>> getUsers(int id, String filterValue) async {
    final String urlString =
        "${ApiConstants.baseUrl}${ApiConstants.getUsers}?adminID=$id&filtervalue=$filterValue";

    final Uri uri = Uri.parse(urlString);

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);

      final List<dynamic> usersJson = data['users'] ?? [];

      return usersJson.map((json) => Users.fromJson(json)).toList();
    } else {
      return [];
    }
  }

  Future<DashboardResult> getDashboardCounts(int id, String filterValue) async {
    final String urlString =
        "${ApiConstants.baseUrl}${ApiConstants.getDashboardCounts}?adminID=$id&filterValue=$filterValue";

    final Uri uri = Uri.parse(urlString);

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final parsed = DashboardCountResponse.fromJson(data);
      return parsed.result;
    } else {
      throw Exception('Failed to load counts');
    }
  }

  Future<ChangePasswordResponse?> changePassword(
    int userId,
    String password,
  ) async {
    try {
      final uri = Uri.parse("${ApiConstants.baseUrl}${ApiConstants.changePassword}");

      final Map<String, dynamic> requestBody = {
        "userId": userId,
        "password": password,
      };

      final response = await http.post(
        uri,
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
        body: jsonEncode(requestBody),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        return ChangePasswordResponse.fromJson(data);
      } else {
        return ChangePasswordResponse(
          success: false,
          message: "Server Error: ${response.statusCode}",
        );
      }
    } catch (e) {
      return ChangePasswordResponse(success: false, message: "Connection failed: $e");
    }
  }

  Future<AddTaskResponse?> addTask(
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
    try {
      final uri = Uri.parse("${ApiConstants.baseUrl}${ApiConstants.addTask}");

      final Map<String, dynamic> requestBody = {
        "userId": userId,
        "taskType": taskType,
        "taskName": taskName,
        "description": description,
        "startDate": startDate,
        "dueDate": dueDate,
        "patient": patient,
        "priority": priority,
        "users": users
      };

      final response = await http.post(
        uri,
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
        body: jsonEncode(requestBody),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        return AddTaskResponse.fromJson(data);
      } else {
        return AddTaskResponse(
          success: false,
          message: "Server Error: ${response.statusCode}",
        );
      }
    } catch (e) {
      return AddTaskResponse(success: false, message: "Connection failed: $e");
    }
  }

  Future<DeleteResponse?> deleteItem(
      int id,
      String tableType,
      int adminID
      ) async {
    try {
      final uri = Uri.parse("${ApiConstants.baseUrl}${ApiConstants.deleteItem}");

      final Map<String, dynamic> requestBody = {
        "id": id,
        "tableType": tableType,
        "adminID": adminID,
      };

      final response = await http.post(
        uri,
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
        body: jsonEncode(requestBody),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        return DeleteResponse.fromJson(data);
      } else {
        return DeleteResponse(
          success: false,
          message: "Server Error: ${response.statusCode}",
        );
      }
    } catch (e) {
      return DeleteResponse(success: false, message: "Connection failed: $e");
    }
  }

}