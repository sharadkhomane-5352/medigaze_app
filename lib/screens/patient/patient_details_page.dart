import 'package:flutter/material.dart';
import 'package:medigaze_app/model/appointment.dart';
import 'package:medigaze_app/model/user.dart';
import 'package:medigaze_app/utils/api_service.dart';
import 'package:medigaze_app/utils/app_colors.dart';

import '../../model/patient.dart';
import '../../utils/label_value_text.dart';

class PatientDetailsPage extends StatefulWidget {
  final Patient patient;

  const PatientDetailsPage({super.key, required this.patient});

  @override
  State<PatientDetailsPage> createState() => _PatientDetailsPagePageState();
}

class _PatientDetailsPagePageState extends State<PatientDetailsPage> {

  @override
  void initState() {
    super.initState();

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: const Text("Patient Details" , style: TextStyle(color: AppColors.white)),
        backgroundColor: AppColors.green,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.white,),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LabelValueText(
              label: 'Reg. Date',
              value: widget.patient.registrationDate,
              labelFlex: 3,
              valueFlex: 7,
            ),
            const SizedBox(height: 10),
            LabelValueText(
              label: 'Patient Id',
              value: widget.patient.patientId,
              labelFlex: 3,
              valueFlex: 7,
            ),
            const SizedBox(height: 10),
            LabelValueText(
              label: 'Reference',
              value: widget.patient.reference,
              labelFlex: 3,
              valueFlex: 7,
            ),
            const SizedBox(height: 10),
            LabelValueText(
              label: 'Reference Name',
              value:  "${widget.patient.referenceName}",
              labelFlex: 3,
              valueFlex: 7,
            ),
            const SizedBox(height: 10),
            LabelValueText(
              label: 'Name',
              value: widget.patient.name,
              labelFlex: 3,
              valueFlex: 7,
            ),
            const SizedBox(height: 10),
            LabelValueText(
              label: 'Email',
              value: "${widget.patient.email}",
              labelFlex: 3,
              valueFlex: 7,
            ),
            const SizedBox(height: 10),
            LabelValueText(
              label: 'Contact',
              value: "+${widget.patient.phone}",
              labelFlex: 3,
              valueFlex: 7,
            ),
            const SizedBox(height: 10),
            LabelValueText(
              label: 'Gender',
              value: widget.patient.gender,
              labelFlex: 3,
              valueFlex: 7,
            ),
            const SizedBox(height: 10),
            LabelValueText(
              label: 'Age',
              value: "${widget.patient.age}",
              labelFlex: 3,
              valueFlex: 7,
            ),
            const SizedBox(height: 10),
            LabelValueText(
              label: 'Address',
              value: "${widget.patient.address}",
              labelFlex: 3,
              valueFlex: 7,
            ),
            const SizedBox(height: 10),
            LabelValueText(
              label: 'Country',
              value: widget.patient.country,
              labelFlex: 3,
              valueFlex: 7,
            ),
            const SizedBox(height: 10),
            LabelValueText(
              label: 'State',
              value: widget.patient.state,
              labelFlex: 3,
              valueFlex: 7,
            ),
            const SizedBox(height: 10),
            LabelValueText(
              label: 'City',
              value: widget.patient.city,
              labelFlex: 3,
              valueFlex: 7,
            ),
          ],
        ),
      ),
    );

  }

}