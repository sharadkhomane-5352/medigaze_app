import 'package:flutter/material.dart';
import 'package:medigaze_app/model/user.dart';
import 'package:medigaze_app/utils/app_colors.dart';

class AttendancePage extends StatefulWidget {
  final User user;

  const AttendancePage({super.key, required this.user});

  @override
  State<AttendancePage> createState() => _AttendancePageState();
}


class _AttendancePageState extends State<AttendancePage> {
   @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.grey,
      appBar: AppBar(
        title: const Text("Attendance" , style: TextStyle(color: AppColors.white)),
        backgroundColor: AppColors.green,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.white,),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: const Center(
        child: Text(
          "No attendance(s) found.",
          style: TextStyle(fontSize: 22),
        ),
      ),
    );
  }  
}