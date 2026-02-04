import 'package:flutter/material.dart';
import 'package:medigaze_app/utils/app_colors.dart';

import '../../model/task.dart';
import '../../utils/label_value_text.dart';

class TaskDetailsPage extends StatefulWidget {
  final Task task;

  const TaskDetailsPage({
    super.key,
    required this.task,
  });

  @override
  State<TaskDetailsPage> createState() => _TaskDetailsPageState();
}

class _TaskDetailsPageState extends State<TaskDetailsPage> {
  @override
  void initState() {
    super.initState();

    // 🔍 Debug to confirm patient name value
    debugPrint('Patient Name from Task => ${widget.task.patientName}');
  }

  String _displayText(String? value) {
    if (value == null || value.trim().isEmpty || value == 'NA') {
      return 'NA';
    }
    return value;
  }

  String _displayDate(DateTime? date) {
    if (date == null) return 'NA';
    return date.toString(); // you can format later
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: const Text(
          "Task Details",
          style: TextStyle(color: AppColors.white),
        ),
        backgroundColor: AppColors.green,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LabelValueText(
              label: 'Status',
              value: _displayText(widget.task.status),
              labelFlex: 3,
              valueFlex: 7,
              valueColor: AppColors.green,
            ),
            const SizedBox(height: 10),

            LabelValueText(
              label: 'Start Date',
              value: _displayText(widget.task.startDate),
              labelFlex: 3,
              valueFlex: 7,
            ),
            const SizedBox(height: 10),

            LabelValueText(
              label: 'Due Date',
              value: _displayText(widget.task.dueDate),
              labelFlex: 3,
              valueFlex: 7,
            ),
            const SizedBox(height: 10),

            LabelValueText(
              label: 'Task Type',
              value: _displayText(widget.task.categoryType),
              labelFlex: 3,
              valueFlex: 7,
            ),
            const SizedBox(height: 10),

            LabelValueText(
              label: 'Task Name',
              value: _displayText(widget.task.title),
              labelFlex: 3,
              valueFlex: 7,
            ),
            const SizedBox(height: 10),

            LabelValueText(
              label: 'Description',
              value: _displayText(widget.task.description),
              labelFlex: 3,
              valueFlex: 7,
            ),
            const SizedBox(height: 10),

            /// ✅ THIS WILL NOW SHOW "Amit"
            LabelValueText(
              label: 'Patient Name',
              value: _displayText(widget.task.patientName),
              labelFlex: 3,
              valueFlex: 7,
            ),
            const SizedBox(height: 10),

            LabelValueText(
              label: 'Task Priority',
              value: _displayText(widget.task.priority),
              labelFlex: 3,
              valueFlex: 7,
            ),
            const SizedBox(height: 10),

            LabelValueText(
              label: 'Assign By',
              value: _displayText(widget.task.assignedBy),
              labelFlex: 3,
              valueFlex: 7,
            ),
            const SizedBox(height: 10),

            LabelValueText(
              label: 'Assign To',
              value: _displayText(widget.task.assignedToFull),
              labelFlex: 3,
              valueFlex: 7,
            ),
          ],
        ),
      ),
    );
  }
}
