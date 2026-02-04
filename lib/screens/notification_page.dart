import 'package:flutter/material.dart';
import 'package:medigaze_app/model/notification_item.dart';
import 'package:medigaze_app/model/user.dart';
import 'package:medigaze_app/utils/api_service.dart';
import 'package:medigaze_app/utils/app_colors.dart';
import 'package:provider/provider.dart';

import '../utils/label_value_text.dart';
import '../view_model/delete_item_view_model.dart';

class NotificationPage extends StatefulWidget {
  final User user;

  const NotificationPage({super.key, required this.user});

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}


class _NotificationPageState extends State<NotificationPage> {

  late Future<List<NotificationItem>> notifications;

   @override
  void initState() {
    super.initState();

    //filterValue = today, week, month, year, pending, completed, inprogress
    notifications = ApiService().getNotifications(widget.user.id, "");
  }

  @override
  Widget build(BuildContext context) {
     return Scaffold(
        backgroundColor: AppColors.grey,
        resizeToAvoidBottomInset: true,
        appBar: AppBar(
          title: const Text("Notification(s)" , style: TextStyle(color: AppColors.white)),
          backgroundColor: AppColors.green,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: AppColors.white,),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
           
            /// Notification List
            _buildNotificationWidget(),

            
            ],
          ),
        ),
   
        
    );
  
  } 
 
  Widget _buildNotificationWidget() {
    return Container(
      padding: const EdgeInsets.all(8),
      child: FutureBuilder<List<NotificationItem>>(
        future: notifications,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No notifications(s) found."));
          }

          return ListView.builder(
            shrinkWrap: true, // ✅ REQUIRED
            physics: const NeverScrollableScrollPhysics(), // ✅ REQUIRED
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) {
              final notification = snapshot.data![index];

              return Card(
                color: AppColors.white,
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                child: ListTile(
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      LabelValueText(
                        label: 'Date & Time',
                        value: notification.dbUpdate,
                        labelFlex: 4,
                        valueFlex: 6,
                      ),
                      LabelValueText(
                        label: 'Type',
                        value: notification.type,
                        labelFlex: 4,
                        valueFlex: 6,
                      ),
                      LabelValueText(
                        label: 'Title',
                        value: notification.title,
                        labelFlex: 4,
                        valueFlex: 6,
                      ),
                    ],
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    color: Colors.red,
                    onPressed: () {
                      _showDeleteConfirmDialog(context, notification.id);
                    },
                  ),
                ),
              );

            },
          );
        },
      ),
    );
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
            child: Column(
              children: [
                Icon(icon, color: color, size: 22),
                const SizedBox(height: 4),
                Text(
                  label,
                  style: TextStyle(
                    color: color,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        );
      }


    void _showDeleteConfirmDialog(BuildContext context,int id) {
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
              "Are you sure you want to delete this appointment? This action cannot be undone.",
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
                  _deleteNotification(id);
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
  Future<void> _deleteNotification(int id) async {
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
          content: const Text("Notification deleted successfully"),
          backgroundColor: AppColors.teal,
        ),
      );

      /// ✅ RELOAD SAME PAGE
      setState(() {
        //filterValue = today, week, month, year, pending, completed, inprogress
        notifications = ApiService().getNotifications(widget.user.id, "");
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