import 'package:flutter/material.dart';
import 'package:medigaze_app/model/user.dart';
import 'package:medigaze_app/screens/patient/new_patient_page.dart';
import 'package:medigaze_app/screens/patient/patient_list_page.dart';
import 'package:medigaze_app/utils/app_colors.dart';

class PatientsPage extends StatefulWidget {
  final User user;

  const PatientsPage({super.key, required this.user});

  @override
  State<PatientsPage> createState() => _PatientsPageState();
}


class _PatientsPageState extends State<PatientsPage> {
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
                Tab(text: "Patient(s)"),
                Tab(text: "New Patient"),
              ],
            ),
          ),
        ),
        body: TabBarView(
          children: [
            PatientListPage(user: widget.user), 
            NewPatientPage(user: widget.user),
          ],
        ),
      ),
    );
  }
}