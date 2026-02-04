import 'package:flutter/material.dart';
import 'package:medigaze_app/model/user.dart';
import 'package:provider/provider.dart';

import '../../utils/app_colors.dart';
import '../../utils/patient_dropdown.dart';
import '../../utils/priority_dropdown.dart';
import '../../utils/users_dropdown.dart';
import '../../view_model/add_task_view_model.dart';

enum TaskType { general, patient }

class NewTaskPage extends StatefulWidget {
  final User user;

  const NewTaskPage({super.key, required this.user});

  @override
  State<NewTaskPage> createState() => _NewTaskPageState();
}

class _NewTaskPageState extends State<NewTaskPage> {
  TaskType _selectedTaskType = TaskType.general;
  final patientController = TextEditingController();
  final taskNameController = TextEditingController();
  final descriptionController = TextEditingController();
  final priorityController = TextEditingController();
  final usersController = TextEditingController ();
  final startDateController = TextEditingController ();
  final dueDateController = TextEditingController ();
  int? selectedPatientId;
  int? selectedPrioritytId;
  String selectedUserIds = "";

  DateTime? startDate;
  DateTime? dueDate;

  @override
  Widget build(BuildContext context) {

    final viewModel = context.watch<AddTaskViewModel>();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const Text("Task Type"),
          Transform.translate(
            offset: const Offset(-8, 0), // negative X shifts left
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Radio<TaskType>(
                  value: TaskType.general,
                  groupValue: _selectedTaskType,
                  onChanged: (value) {
                    setState(() {
                      _selectedTaskType = value!;
                    });
                  },
                ),
                const SizedBox(width: 4),
                const Text("General/Staff Related"),

                const SizedBox(width: 16), // spacing between the radios

                Radio<TaskType>(
                  value: TaskType.patient,
                  groupValue: _selectedTaskType,
                  onChanged: (value) {
                    setState(() {
                      _selectedTaskType = value!;
                    });
                  },
                ),
                const SizedBox(width: 4),
                const Text("Patient Related"),
              ],
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: taskNameController,
            decoration: InputDecoration(
              labelText: "Task Name",
              prefixIcon: const Icon(Icons.task),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          const SizedBox(height: 16),

          TextField(
            controller: descriptionController,
            decoration: InputDecoration(
              labelText: "Description",
              prefixIcon: const Icon(Icons.description),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          const SizedBox(height: 16),

          InkWell(
            onTap: () => _pickDateTime(isStartDate: true),
            child: IgnorePointer(
              child: TextFormField(
                controller: startDateController,
                decoration: InputDecoration(
                  labelText: 'Start Date',
                  prefixIcon: const Icon(Icons.calendar_month),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 16),

          InkWell(
            onTap: () => _pickDateTime(isStartDate: false),
            child: IgnorePointer(
              child: TextFormField(
                controller: dueDateController,
                decoration: InputDecoration(
                  labelText: 'Due Date',
                  prefixIcon: const Icon(Icons.calendar_month),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 16),

          if (_selectedTaskType == TaskType.patient) ...[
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

          PriorityDropdown(
            priorityController: priorityController,
            user: widget.user,
            onPrioritySelected: (priority) {
              setState(() {
                selectedPrioritytId = priority.id;
              });
            },
          ),
          const SizedBox(height: 16),
          UsersDropdown(
            user: widget.user,
            usersController: usersController,
            onUsersSelected: (list) {
              selectedUserIds = "${list.map((e) => e.id).join(',')}";
              debugPrint(
                "Selected User IDs: ${list.map((e) => e.id).join(',')}",
              );
            },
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
              "Add Task",
              style: TextStyle(fontSize: 18),
            ),
          ),
        ],
      ),
    );
  }

  /// ---------------- DATE PICKER ----------------
  Future<void> _pickDateTime({required bool isStartDate}) async {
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
      if (isStartDate) {
        startDate = pickedDateTime;
        startDateController.text = _formatDateTime(pickedDateTime);
      } else {
        dueDate = pickedDateTime;
        dueDateController.text = _formatDateTime(pickedDateTime);
      }
    });
  }
  String _formatDateTime(DateTime dateTime) {
    return "${dateTime.year}-${dateTime.month.toString().padLeft(2, '0')}-"
        "${dateTime.day.toString().padLeft(2, '0')} "
        "${dateTime.hour.toString().padLeft(2, '0')}:"
        "${dateTime.minute.toString().padLeft(2, '0')}";
  }

  Future<void> _handleAddTask(AddTaskViewModel viewModel) async {

    if (taskNameController.text.isEmpty) {
      _showSnack("Please enter employee code");
      return;
    }
    if (startDate.toString().isEmpty) {
      _showSnack("Please select start date");
      return;
    }
    if (dueDate.toString().isEmpty) {
      _showSnack("Please select due date");
      return;
    }
    if (priorityController.text.isEmpty) {
      _showSnack("Please select priority");
      return;
    }
    if (usersController.text.isEmpty) {
      _showSnack("Please select user");
      return;
    }
    if(_selectedTaskType == TaskType.patient && selectedPatientId.toString().isEmpty){
      _showSnack("Please select patient");
      return;
    }

    await viewModel.addTask(
        widget.user.id,
        _selectedTaskType.toString(),
        taskNameController.text.trim(),
        descriptionController.text.trim(),
        startDate.toString(),
        dueDate.toString(),
        selectedPatientId.toString(),
        selectedPrioritytId.toString(),
        selectedUserIds
    );

    final response = viewModel.response;
    if (!mounted) return;

    if (response != null && response.success == true) {

      _showSnack(response.message ?? "Task Added.", success: true);

      setState(() {});
    } else {
      _showSnack(response?.message ?? "Task adding failed");
    }
  }

  void _showSnack(String msg, {bool success = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: success ? AppColors.teal : Colors.red,
      ),
    );
  }
}
