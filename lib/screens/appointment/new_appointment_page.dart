import 'package:flutter/material.dart';
import 'package:medigaze_app/model/user.dart';
import 'package:provider/provider.dart';

import '../../utils/app_colors.dart';
import '../../utils/country_code_dropdown.dart';
import '../../utils/doctor_dropdown.dart';
import '../../utils/patient_dropdown.dart';
import '../../view_model/add_task_view_model.dart';

enum ReferenceType { self, doctor, other }
enum PatientType { newer, existing }
enum GenderType { male, female, other }

class NewAppointmentPage extends StatefulWidget {
  final User user;

  const NewAppointmentPage({super.key, required this.user});

  @override
  State<NewAppointmentPage> createState() => _NewAppointmentPageState();
}


class _NewAppointmentPageState extends State<NewAppointmentPage> {

  ReferenceType _selectedReferenceType = ReferenceType.self;
  PatientType _selectedPatientType = PatientType.newer;
  GenderType _selectedGenderType= GenderType.male;
  final doctorController = TextEditingController();
  final doctorNameController = TextEditingController();
  final patientController = TextEditingController();
  final patientNameController = TextEditingController();
  final appointmentDateController = TextEditingController();
  final countryCodeController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final dateOfBirthController = TextEditingController();
  final addressController = TextEditingController();
  int? selectedDoctorId;
  int? selectedPatientId;
  DateTime? appointmentDate;
  DateTime? dateOfBirth;

  @override
  void initState() {
    super.initState();

    appointmentDateController.text = _formatDateTime(DateTime.now());
  }
  @override
  Widget build(BuildContext context) {

    final viewModel = context.watch<AddTaskViewModel>();
    
    return SingleChildScrollView(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          InkWell(
            onTap: () => _pickDateTime(isAppointmentDate: true),
            child: IgnorePointer(
              child: TextFormField(
                controller: appointmentDateController,
                decoration: InputDecoration(
                  labelText: 'Appointment Date',
                  prefixIcon: const Icon(Icons.calendar_month),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ),

          const Text("Reference Type"),
          Transform.translate(
            offset: const Offset(-8, 0), // negative X shifts left
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Radio<ReferenceType>(
                  value: ReferenceType.self,
                  groupValue: _selectedReferenceType,
                  onChanged: (value) {
                    setState(() {
                      _selectedReferenceType = value!;
                    });
                  },
                ),
                const SizedBox(width: 4),
                const Text("Self/Walk In"),

                const SizedBox(width: 16), // spacing between the radios

                Radio<ReferenceType>(
                  value: ReferenceType.doctor,
                  groupValue: _selectedReferenceType,
                  onChanged: (value) {
                    setState(() {
                      _selectedReferenceType = value!;
                    });
                  },
                ),
                const SizedBox(width: 4),
                const Text("Doctor"),

                const SizedBox(width: 16), // spacing between the radios

                Radio<ReferenceType>(
                  value: ReferenceType.other,
                  groupValue: _selectedReferenceType,
                  onChanged: (value) {
                    setState(() {
                      _selectedReferenceType = value!;
                    });
                  },
                ),
                const SizedBox(width: 4),
                const Text("Other"),
              ],
            ),
          ),
          const SizedBox(height: 16),

          if (_selectedReferenceType == ReferenceType.doctor) ...[
            const SizedBox(width: 4),
            DoctorDropdown(
              doctorController: doctorController,
              user: widget.user,
              onDoctorSelected: (doctor) {
                setState(() {
                  selectedDoctorId = doctor?.id;
                });
              },
            ),
            const SizedBox(height: 16),
          ],
          if (_selectedReferenceType == ReferenceType.other) ...[
            const SizedBox(width: 4),
            TextField(
              controller: doctorNameController,
              decoration: InputDecoration(
                labelText: "Doctor Name",
                prefixIcon: const Icon(Icons.person),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],

          const Text("Patient Type"),
          Transform.translate(
            offset: const Offset(-8, 0), // negative X shifts left
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Radio<PatientType>(
                  value: PatientType.newer,
                  groupValue: _selectedPatientType,
                  onChanged: (value) {
                    setState(() {
                      _selectedPatientType = value!;
                    });
                  },
                ),
                const SizedBox(width: 4),
                const Text("New"),

                const SizedBox(width: 16), // spacing between the radios

                Radio<PatientType>(
                  value: PatientType.existing,
                  groupValue: _selectedPatientType,
                  onChanged: (value) {
                    setState(() {
                      _selectedPatientType = value!;
                    });
                  },
                ),
                const SizedBox(width: 4),
                const Text("Existing"),
              ],
            ),
          ),
          const SizedBox(height: 16),

          if (_selectedPatientType == PatientType.existing) ...[
            const SizedBox(width: 4),
            PatientDropdown(
              patientController: patientController,
              user: widget.user,
              onPatientSelected: (patient) {
                setState(() {
                  selectedPatientId = patient?.id;
                });
              },
            ),
            const SizedBox(height: 16),
          ],
          if (_selectedPatientType == PatientType.newer) ...[
            const SizedBox(width: 4),
            TextField(
              controller: patientNameController,
              decoration: InputDecoration(
                labelText: "Patient Name",
                prefixIcon: const Icon(Icons.person),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],

          const Text("Gender"),
          Transform.translate(
            offset: const Offset(-8, 0), // negative X shifts left
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Radio<GenderType>(
                  value: GenderType.male,
                  groupValue: _selectedGenderType,
                  onChanged: (value) {
                    setState(() {
                      _selectedGenderType = value!;
                    });
                  },
                ),
                const SizedBox(width: 4),
                const Text("Male"),

                const SizedBox(width: 16), // spacing between the radios

                Radio<GenderType>(
                  value: GenderType.female,
                  groupValue: _selectedGenderType,
                  onChanged: (value) {
                    setState(() {
                      _selectedGenderType = value!;
                    });
                  },
                ),
                const SizedBox(width: 4),
                const Text("Female"),

                const SizedBox(width: 16), // spacing between the radios

                Radio<GenderType>(
                  value: GenderType.other,
                  groupValue: _selectedGenderType,
                  onChanged: (value) {
                    setState(() {
                      _selectedGenderType = value!;
                    });
                  },
                ),
                const SizedBox(width: 4),
                const Text("Other"),
              ],
            ),
          ),
          const SizedBox(height: 16),

          InkWell(
            onTap: () => _pickDate(isStartDate: true),
            child: IgnorePointer(
              child: TextFormField(
                controller: dateOfBirthController,
                decoration: InputDecoration(
                  labelText: 'Date of Birth',
                  prefixIcon: const Icon(Icons.calendar_month),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 10),

          TextField(
            controller: emailController,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              labelText: "Email",
              prefixIcon: const Icon(Icons.email),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          const SizedBox(height: 10),

          CountryCodeDropdown(
            codeController: countryCodeController,
            user: widget.user,
          ),
          const SizedBox(height: 10),

          TextField(
            controller: phoneController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: "Phone",
              prefixIcon: const Icon(Icons.phone),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: addressController,
            decoration: InputDecoration(
              labelText: "Address",
              prefixIcon: const Icon(Icons.location_city),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),

          const SizedBox(height: 20),

          viewModel.isLoading
              ? const CircularProgressIndicator()
              : ElevatedButton(
            onPressed: () => _handleAddTask(viewModel),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.green,
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 2,
            ),
            child: const Text(
              "Add Appointment",
              style: TextStyle(fontSize: 18),
            ),
          ),
        ],
      ),
    );
  }

  /// ---------------- DATE PICKER ----------------
  Future<void> _pickDateTime({required bool isAppointmentDate}) async {
    // 1️⃣ Pick Date
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (pickedDate == null) return;

    // 2️⃣ Pick Time
    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (pickedTime == null) return;

    // 3️⃣ Combine Date + Time
    final DateTime pickedDateTime = DateTime(
      pickedDate.year,
      pickedDate.month,
      pickedDate.day,
      pickedTime.hour,
      pickedTime.minute,
    );

    setState(() {
      if (isAppointmentDate) {
        appointmentDate = pickedDateTime;
        appointmentDateController.text = _formatDateTime(pickedDateTime);
      }
      else{
        dateOfBirth = pickedDateTime;
        dateOfBirthController.text = _formatDateTime(pickedDateTime);
      }
    });
  }
  String _formatDateTime(DateTime dateTime) {
    return "${dateTime.year}-${dateTime.month.toString().padLeft(2, '0')}-"
        "${dateTime.day.toString().padLeft(2, '0')} "
        "${dateTime.hour.toString().padLeft(2, '0')}:"
        "${dateTime.minute.toString().padLeft(2, '0')}";
  }

  Future<void> _pickDate({required bool isStartDate}) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (pickedDate == null) return;

    setState(() {
      if (isStartDate) {
        dateOfBirth = pickedDate;
        dateOfBirthController.text = _formatDate(pickedDate);
      }
    });
  }

  String _formatDate(DateTime date) {
    return "${date.year}-${date.month.toString().padLeft(2, '0')}-"
        "${date.day.toString().padLeft(2, '0')}";
  }

  void _handleAddTask(AddTaskViewModel viewModel) {}
}
