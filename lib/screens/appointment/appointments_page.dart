import 'package:flutter/material.dart';
import 'package:medigaze_app/model/user.dart';
import 'package:medigaze_app/screens/appointment/appointments_list_page.dart';
import 'package:medigaze_app/screens/appointment/new_appointment_page.dart';
import 'package:medigaze_app/utils/app_colors.dart';

class AppointmentsPage extends StatefulWidget {
  final User user;

  const AppointmentsPage({super.key, required this.user});

  @override
  State<AppointmentsPage> createState() => _AppointmentsPageState();
}


class _AppointmentsPageState extends State<AppointmentsPage> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 1,
          flexibleSpace: const SafeArea(
            child: TabBar(
              labelColor: AppColors.teal,  
              unselectedLabelColor: AppColors.black, 
              indicatorColor: AppColors.green, 
              tabs: [
                Tab(text: "Appointment(s)"),
                Tab(text: "New Appointment"),
              ],
            ),
          ),
        ),
        body: TabBarView(
          children: [
            AppointmentsListPage(user: widget.user), 
            NewAppointmentPage(user: widget.user),
          ],
        ),
      ),
    );
  }
}