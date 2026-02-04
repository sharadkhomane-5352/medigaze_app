import 'package:flutter/material.dart';

import '../model/appointment.dart';
import '../model/doctor.dart';
import '../model/patient.dart';
import '../model/task.dart';
import '../model/user.dart';
import 'api_service.dart';

class DoctorDropdown extends StatefulWidget {
  final TextEditingController doctorController;
  final User user;
  final Appointment? appointment;

  /// Callback to send selected patient to parent (optional)
  final Function(Doctor?)? onDoctorSelected;

  const DoctorDropdown({
    super.key,
    required this.doctorController,
    required this.user,
    this.appointment,
    this.onDoctorSelected,
  });

  @override
  State<DoctorDropdown> createState() => _DoctorDropdownState();
}

class _DoctorDropdownState extends State<DoctorDropdown> {
  List<Doctor> doctors = [];
  Doctor? selectedDoctor;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadPatients();
  }

  Future<void> loadPatients() async {
    try {
      doctors = await ApiService().getDoctors(widget.user.id, "");

      // ✅ Preselect patient ONLY if task & patientName exist
      if (widget.appointment?.name != null &&
          widget.appointment!.name!.isNotEmpty) {
        selectedDoctor = doctors
            .where((p) => p.name == widget.appointment!.name)
            .cast<Doctor?>()
            .firstOrNull;

        if (selectedDoctor != null) {
          widget.doctorController.text = selectedDoctor!.id.toString();
        }
      }
    } catch (e) {
      debugPrint('Error loading doctors: $e');
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return DropdownButtonFormField<Doctor?>(
      decoration: InputDecoration(
        labelText: "Doctor",
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      hint: const Text("Select Doctor"),
      value: selectedDoctor,
      validator: (_) => null, // ✅ NOT mandatory
      items: [
        const DropdownMenuItem<Doctor?>(
          value: null,
          child: Text("None"),
        ),
        ...doctors.map((doctor) {
          return DropdownMenuItem<Doctor?>(
            value: doctor,
            child: Text(doctor.name),
          );
        }).toList(),
      ],
      onChanged: (Doctor? value) {
        setState(() {
          selectedDoctor = value;
          widget.doctorController.text = value?.id.toString() ?? "";
        });

        widget.onDoctorSelected?.call(value);
      },
    );
  }
}

/// ✅ Helper extension for safe firstOrNull
extension FirstOrNullExtension<T> on Iterable<T> {
  T? get firstOrNull => isEmpty ? null : first;
}
