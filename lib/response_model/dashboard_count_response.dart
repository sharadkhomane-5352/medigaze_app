import 'package:medigaze_app/model/dashboard_result.dart';

class DashboardCountResponse {
  final bool status;
  final DashboardResult result;

  DashboardCountResponse({
    required this.status,
    required this.result,
  });

  factory DashboardCountResponse.fromJson(Map<String, dynamic> json) {
    return DashboardCountResponse(
      status: json['status'],
      result: DashboardResult.fromJson(json['result']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'result': result.toJson(),
    };
  }
}