import 'package:flutter/material.dart';
import 'package:medigaze_app/model/appointment.dart';
import 'package:medigaze_app/model/user.dart';
import 'package:medigaze_app/utils/api_service.dart';
import 'package:medigaze_app/utils/app_colors.dart';

import '../../utils/label_value_text.dart';

class AppointmentDetailsPage extends StatefulWidget {
  final Appointment appointment;

  const AppointmentDetailsPage({super.key, required this.appointment});

  @override
  State<AppointmentDetailsPage> createState() => _AppointmentDetailsPageState();
}

class _AppointmentDetailsPageState extends State<AppointmentDetailsPage> {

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
        title: const Text("Appointment Details" , style: TextStyle(color: AppColors.white)),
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
              label: 'Status',
              value: widget.appointment.status,
              labelFlex: 3,
              valueFlex: 7,
                valueColor: AppColors.green
            ),
            const SizedBox(height: 10),
            LabelValueText(
              label: 'Apt. Date',
              value: widget.appointment.appointmentDate,
              labelFlex: 3,
              valueFlex: 7,
            ),
            const SizedBox(height: 10),
            LabelValueText(
              label: 'Patient Id',
              value: widget.appointment.patientId,
              labelFlex: 3,
              valueFlex: 7,
            ),
            const SizedBox(height: 10),
            LabelValueText(
              label: 'Name',
              value: widget.appointment.name,
              labelFlex: 3,
              valueFlex: 7,
            ),
            const SizedBox(height: 10),
            LabelValueText(
              label: 'Email',
              value: widget.appointment.email,
              labelFlex: 3,
              valueFlex: 7,
            ),
            const SizedBox(height: 10),
            LabelValueText(
              label: 'Contact',
              value: "+${widget.appointment.countryCode} ${widget.appointment.phone}",
              labelFlex: 3,
              valueFlex: 7,
            ),
            const SizedBox(height: 10),
            LabelValueText(
              label: 'Gender',
              value: widget.appointment.gender,
              labelFlex: 3,
              valueFlex: 7,
            ),
            const SizedBox(height: 10),
            LabelValueText(
              label: 'Age',
              value: widget.appointment.age,
              labelFlex: 3,
              valueFlex: 7,
            ),
            const SizedBox(height: 10),
            LabelValueText(
              label: 'Address',
              value: widget.appointment.address,
              labelFlex: 3,
              valueFlex: 7,
            ),
            const SizedBox(height: 10),
            LabelValueText(
              label: 'Country',
              value: widget.appointment.country,
              labelFlex: 3,
              valueFlex: 7,
            ),
            const SizedBox(height: 10),
            LabelValueText(
              label: 'State',
              value: widget.appointment.state,
              labelFlex: 3,
              valueFlex: 7,
            ),
            const SizedBox(height: 10),
            LabelValueText(
              label: 'City',
              value: widget.appointment.city,
              labelFlex: 3,
              valueFlex: 7,
            ),
          ],
        ),
      ),
    );

  }

}