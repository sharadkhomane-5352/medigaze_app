import 'package:flutter/material.dart';

import '../model/patient.dart';
import '../model/task.dart';
import '../model/user.dart';
import 'api_service.dart';

class PatientDropdown extends StatefulWidget {
  final TextEditingController patientController;
  final User user;
  final Task? task;

  /// Callback to send selected patient to parent (optional)
  final Function(Patient?)? onPatientSelected;

  const PatientDropdown({
    super.key,
    required this.patientController,
    required this.user,
    this.task,
    this.onPatientSelected,
  });

  @override
  State<PatientDropdown> createState() => _PatientDropdownState();
}

class _PatientDropdownState extends State<PatientDropdown> {
  List<Patient> patients = [];
  Patient? selectedPatient;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadPatients();
  }

  Future<void> loadPatients() async {
    try {
      patients = await ApiService().getPatients(widget.user.id, "");

      // ✅ Preselect patient ONLY if task & patientName exist
      if (widget.task?.patientName != null &&
          widget.task!.patientName!.isNotEmpty) {
        selectedPatient = patients
            .where((p) => p.name == widget.task!.patientName)
            .cast<Patient?>()
            .firstOrNull;

        if (selectedPatient != null) {
          widget.patientController.text = selectedPatient!.id.toString();
        }
      }
    } catch (e) {
      debugPrint('Error loading patients: $e');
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

    return DropdownButtonFormField<Patient?>(
      decoration: InputDecoration(
        labelText: "Patient",
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      hint: const Text("Select Patient"),
      value: selectedPatient,
      validator: (_) => null, // ✅ NOT mandatory
      items: [
        const DropdownMenuItem<Patient?>(
          value: null,
          child: Text("None"),
        ),
        ...patients.map((patient) {
          return DropdownMenuItem<Patient?>(
            value: patient,
            child: Text(patient.name),
          );
        }).toList(),
      ],
      onChanged: (Patient? value) {
        setState(() {
          selectedPatient = value;
          widget.patientController.text = value?.id.toString() ?? "";
        });

        widget.onPatientSelected?.call(value);
      },
    );
  }
}

/// ✅ Helper extension for safe firstOrNull
extension FirstOrNullExtension<T> on Iterable<T> {
  T? get firstOrNull => isEmpty ? null : first;
}
