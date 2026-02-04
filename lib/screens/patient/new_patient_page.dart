import 'package:flutter/material.dart';
import 'package:medigaze_app/model/user.dart';

class NewPatientPage extends StatefulWidget {
  final User user;

  const NewPatientPage({super.key, required this.user});

  @override
  State<NewPatientPage> createState() => _NewPatientPageState();
}


class _NewPatientPageState extends State<NewPatientPage> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text("New Patient Screen", style: TextStyle(fontSize: 22)),
    );
  }
}
