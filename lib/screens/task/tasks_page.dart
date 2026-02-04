import 'package:flutter/material.dart';
import 'package:medigaze_app/model/user.dart';
import 'package:medigaze_app/screens/task/New_task_page.dart';
import 'package:medigaze_app/screens/task/task_list_page.dart';
import 'package:medigaze_app/utils/app_colors.dart';

class TasksPage extends StatefulWidget {
  final User user;

  const TasksPage({super.key, required this.user});

  @override
  State<TasksPage> createState() => _TasksPageState();
}


class _TasksPageState extends State<TasksPage> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 1,
          flexibleSpace: const SafeArea(
            child: TabBar(
              labelColor: AppColors.teal,  
              unselectedLabelColor: AppColors.black, 
              indicatorColor: AppColors.green, 
              tabs: [
                Tab(text: "Task(s)"),
                Tab(text: "New Task"),
              ],
            ),
          ),
        ),
        body: TabBarView(
          children: [
            TaskListPage(user: widget.user), 
            NewTaskPage(user: widget.user),
          ],
        ),
      ),
    );
  }
}