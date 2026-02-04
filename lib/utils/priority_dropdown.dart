import 'package:flutter/material.dart';

import '../model/patient.dart';
import '../model/priority.dart';
import '../model/task.dart';
import '../model/user.dart';
import 'api_service.dart';

class PriorityDropdown extends StatefulWidget {
  final TextEditingController priorityController;
  final User user;
  final Task? task;

  /// Callback to send selected patient to parent
  final Function(Priority priority)? onPrioritySelected;

  const PriorityDropdown({
    super.key,
    required this.priorityController,
    required this.user,
    this.task,
    this.onPrioritySelected,
  });

  @override
  State<PriorityDropdown> createState() => _PriorityDropdownState();
}

class _PriorityDropdownState extends State<PriorityDropdown> {
  List<Priority> priorities = [];
  Priority? selectedPriority;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadPriorities();
  }

  Future<void> loadPriorities() async {
    try {
      priorities = await ApiService().getPriorities(widget.user.id, "");

      // ✅ Preselect patient ONLY if task & patientName exist
      if (widget.task?.priority != null &&
          widget.task!.priority!.isNotEmpty) {

        for (int i = 0; i < priorities.length; i++) {
          if(priorities[i].name == widget.task?.priority){
            selectedPriority = priorities[i];
            widget.priorityController.text = selectedPriority!.name.toString();
          }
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
    return isLoading
        ? const Center(child: CircularProgressIndicator())
        : DropdownButtonFormField<Priority>(
            decoration: InputDecoration(
              labelText: "Priority",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),

            hint: const Text("Select Priority"),
            value: selectedPriority,
            items: priorities.map((dept) {
              return DropdownMenuItem<Priority>(
                value: dept,
                child: Text(dept.name),
              );
            }).toList(),
            onChanged: (Priority? value) {
              if (value == null) return;

              setState(() {
                selectedPriority = value;

                // ✅ store departmentId
                widget.priorityController.text = value.id.toString();

                // ✅ send selected patient to parent
                widget.onPrioritySelected?.call(value);
              });
            },
          );
  }
}
