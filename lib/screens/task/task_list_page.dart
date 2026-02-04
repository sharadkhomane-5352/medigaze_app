import 'package:flutter/material.dart';
import 'package:medigaze_app/model/task.dart';
import 'package:medigaze_app/model/user.dart';
import 'package:medigaze_app/screens/task/task_details_page.dart';
import 'package:medigaze_app/utils/api_service.dart';
import 'package:medigaze_app/utils/app_colors.dart';
import 'package:provider/provider.dart';

import '../../utils/label_value_text.dart';
import '../../view_model/delete_item_view_model.dart';
import 'edit_task_page.dart';

class TaskListPage extends StatefulWidget {
  final User user;

  const TaskListPage({super.key, required this.user});

  @override
  State<TaskListPage> createState() => _TaskListPageState();
}

class _TaskListPageState extends State<TaskListPage> {
    
  late Future<List<Task>> tasks;

  @override
  void initState() {
    super.initState();
   //filterValue = title or task_id
    tasks = ApiService().getTasks(widget.user.id, "");
  }

  @override
  Widget build(BuildContext context) {
     return Scaffold(
      backgroundColor: AppColors.grey,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
           
            /// Task List
            _buildTasksWidget(),

            
          ],
        ),
      ),
    );
  
  }
  

  Widget _buildTasksWidget() {
    return Container(
      padding: const EdgeInsets.all(8),
      child: FutureBuilder<List<Task>>(
        future: tasks,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No task(s) found."));
          }

          return ListView.builder(
            shrinkWrap: true, // ✅ REQUIRED
            physics: const NeverScrollableScrollPhysics(), // ✅ REQUIRED
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) {
              final task = snapshot.data![index];

              return Card(
                color: AppColors.white,
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                child: Column(
                  children: [
                    ListTile(
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          LabelValueText(
                            label: 'Task ID',
                            value: "${task.taskId}",
                            labelFlex: 4,
                            valueFlex: 6,
                          ),
                          LabelValueText(
                            label: 'Task Name',
                            value: task.title,
                            labelFlex: 4,
                            valueFlex: 6,
                          ),
                          LabelValueText(
                            label: 'Task Type',
                            value: task.categoryType,
                            labelFlex: 4,
                            valueFlex: 6,
                          ),
                          LabelValueText(
                            label: 'Priority',
                            value: task.priority,
                            labelFlex: 4,
                            valueFlex: 6,
                          ),
                          LabelValueText(
                            label: 'Due Date & Time',
                            value: task.dueDate.toString(),
                            labelFlex: 4,
                            valueFlex: 6,
                          ),
                        ],
                      ),
                      trailing: Chip(
                        label: Text(getStatusText(task.status)),
                        backgroundColor: task.status == "Complete"
                            ? Colors.green[100]
                            : Colors.orange[100],
                      ),
                    ),  

                    /// Action section
                    const Divider(height: 1),

                    Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                _actionButton(
                                  icon: Icons.visibility,
                                  label: "View",
                                  color: Colors.blue,
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => TaskDetailsPage(task: task),
                                      ),
                                    );
                                  },
                                ),
                                _actionButton(
                                  icon: Icons.edit,
                                  label: "Edit",
                                  color: Colors.orange,
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => EditTaskPage(task: task, user: widget.user),
                                      ),
                                    );
                                  },
                                ),
                                _actionButton(
                                  icon: Icons.delete,
                                  label: "Delete",
                                  color: Colors.red,
                                  onTap: () {
                                    _showDeleteConfirmDialog(context, task.id);
                                  },
                                ),
                              ],
                            ),
                          ),

                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  String getStatusText(String status) {
    switch (status) {
      case "Pending":
        return "Pending";
      case "Complete":
        return "Complete";
      case "In Progress":
        return "In Progress";
      default:
        return "Pending";
    }
  }


    Widget _actionButton({
  required IconData icon,
  required String label,
  required Color color,
  required VoidCallback onTap,
      }) {
      return InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: TextStyle(
                  color: color,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: 6),
              Icon(
                icon,
                color: color,
                size: 22,
              ),
            ],
          ),
        ),
      );


      /*return OutlinedButton(
          onPressed: onTap,
          style: OutlinedButton.styleFrom(
            foregroundColor: color,
            side: BorderSide(color: color),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: 6),
              Icon(
                icon,
                size: 18,
              ),
            ],
          ),
        );*/

      }


    void _showDeleteConfirmDialog(BuildContext context, int id) {
      showDialog(
        context: context,
        barrierDismissible: false, // must choose an action
        builder: (context) {
          return AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            title: Row(
              children: const [
                Icon(Icons.warning, color: Colors.red),
                SizedBox(width: 8),
                Text("Confirm Delete"),
              ],
            ),
            content: const Text(
              "Are you sure you want to delete this task? This action cannot be undone.",
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text(
                  "Cancel",
                  style: TextStyle(color: AppColors.black),

                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);

                  // 👉 CALL DELETE API HERE
                  _deleteTask(id);
                },
                child: const Text(
                  "Delete",
                  style: TextStyle(color: Colors.red),
                ),
              ),
            ],
          );
        },
      );
  }

  Future<void> _deleteTask(int id) async {
    final viewModel = context.read<DeleteItemViewModel>();
    final userId = widget.user.id;
    print("id--$id");
    print("userId--$userId");
    final success = await viewModel.deleteItem(
      id,
      "tasks",
      userId,
    );

    if (!mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text("Task deleted successfully"),
          backgroundColor: AppColors.teal,
        ),
      );

      /// ✅ RELOAD SAME PAGE
      setState(() {
        //filterValue = title or task_id
        tasks = ApiService().getTasks(widget.user.id, "");
      });

    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text("Delete failed"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
}