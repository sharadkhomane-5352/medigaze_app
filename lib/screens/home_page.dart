import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:medigaze_app/model/appointment.dart';
import 'package:medigaze_app/model/user.dart';
import 'package:medigaze_app/utils/api_service.dart';
import 'package:medigaze_app/utils/app_colors.dart';
import 'package:intl/intl.dart';

import '../utils/label_value_text.dart';
import '../view_model/delete_item_view_model.dart';
import 'appointment/appointment_details_page.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  final User user;

  const HomePage({super.key, required this.user});

  @override
  State<HomePage> createState() => _HomePage();

}

class _HomePage extends State<HomePage> {

  late Future<List<Appointment>> appointments;

  late TextEditingController appointmentController;
  late TextEditingController taskController;
  late TextEditingController patientController;

  int appointmentCount = 0;
  int taskCount = 0;
  int patientCount = 0;

  bool isLoading = true;
  @override
  void initState() {
    super.initState();

    //filterValue = name/email/phone/patient_id/address
    final today = DateFormat('yyyy-MM-dd').format(DateTime.now());
    appointments = ApiService().getAppointments(widget.user.id, "", "");

    appointmentController = TextEditingController();
    taskController = TextEditingController();
    patientController = TextEditingController();

    fetchCounts();
  }

  Future<void> fetchCounts() async {
    try {
      //filterValue = today, week, month, year, pending, completed, inprogress
      final counts =
          await ApiService().getDashboardCounts(widget.user.id, "");

      setState(() {
        appointmentCount = counts.appointmentCount;
        taskCount = counts.taskCount;
        patientCount = counts.patientCount;

        appointmentController.text =
            appointmentCount.toString();
        taskController.text =
            taskCount.toString();
        patientController.text =
            patientCount.toString();

        isLoading = false;
      });
    } catch (e) {
      debugPrint('Error fetching counts: $e');
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.grey,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// SUMMARY CARDS
           _buildSummaryCards(),

            /// RECEIVED REQUESTS HEADING
            const Padding(
              padding: EdgeInsets.all(12),

              child: Text(
                "Today's Appointment(s)",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),

            /// RECEIVED LIST
            _buildAppointmentsWidget(),


          ],
        ),
      ),
    );
  }


  Widget _buildAppointmentsWidget() {
    return Container(
      padding: const EdgeInsets.all(8),
      child: FutureBuilder<List<Appointment>>(
        future: appointments,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No appointment(s) found."));
          }

          return ListView.builder(
            shrinkWrap: true, // ✅ REQUIRED
            physics: const NeverScrollableScrollPhysics(), // ✅ REQUIRED
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) {
              final appointment = snapshot.data![index];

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
                            label: 'Patient Id',
                            value: appointment.patientId,
                            labelFlex: 4,
                            valueFlex: 6,
                          ),
                          LabelValueText(
                            label: 'Name',
                            value: appointment.name,
                            labelFlex: 4,
                            valueFlex: 6,
                          ),
                          LabelValueText(
                            label: 'Contact',
                            value: "+${appointment.countryCode} ${appointment.phone}",
                            labelFlex: 4,
                            valueFlex: 6,
                          ),
                          LabelValueText(
                            label: 'Gender',
                            value: appointment.gender,
                            labelFlex: 4,
                            valueFlex: 6,
                          ),
                          LabelValueText(
                            label: 'Age',
                            value: appointment.age,
                            labelFlex: 4,
                            valueFlex: 6,
                          ),
                          LabelValueText(
                            label: 'Date & Time',
                            value: appointment.appointmentDate,
                            labelFlex: 4,
                            valueFlex: 6,
                          ),
                        ],
                      ),
                      trailing: Chip(
                        label: Text(getStatusText(appointment.status)),
                        backgroundColor: appointment.status == "Scheduled"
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
                                  builder: (context) => AppointmentDetailsPage(appointment: appointment),
                                ),
                              );
                            },
                          ),
                          _actionButton(
                            icon: Icons.edit,
                            label: "Edit",
                            color: Colors.orange,
                            onTap: () {
                              // Edit logic
                            },
                          ),
                          _actionButton(
                            icon: Icons.delete,
                            label: "Delete",
                            color: Colors.red,
                            onTap: () {
                              _showDeleteConfirmDialog(context, appointment.appointmentId);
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
      case "Arrived in":
        return "Arrived In";
      case "Scheduled":
        return "Scheduled";
      case "Completed":
        return "Completed";
      case "Cancelled":
        return "Cancelled";
      case "In consultation":
        return "In Consultation";
      default:
        return "Arrived In";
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
                _deleteAppointment(id);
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

  Widget _buildSummaryCards() {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Expanded(
            child: _summaryCard(
              count: appointmentCount ,
              label: "Appointment(s)",
              icon: Icons.calendar_today,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _summaryCard(
              count: taskCount,
              label: "Task(s)",
              icon: Icons.task,
            ),
          ),

          const SizedBox(width: 12),
          Expanded(
            child: _summaryCard(
              count: patientCount,
              label: "Patient(s)",
              icon: Icons.person,
            ),
          ),
        ],
      ),
    );
  }

  Widget _summaryCard({
    required int count,
    required String label,
    required IconData icon,
  }) {
    return Card(
      elevation: 3,
      color: AppColors.white,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, size: 30, color: AppColors.green),
            const SizedBox(height: 8),
            Text(
              count.toString(),
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(label, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
  Future<void> _deleteAppointment(int id) async {
    final viewModel = context.read<DeleteItemViewModel>();
    final userId = widget.user.id;
    print("id--$id");
    print("userId--$userId");
    final success = await viewModel.deleteItem(
      id,
      "appointment_master",
      userId,
    );

    if (!mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text("Appointment deleted successfully"),
          backgroundColor: AppColors.teal,
        ),
      );

      /// ✅ RELOAD SAME PAGE
      setState(() {
        appointments = ApiService()
            .getAppointments(widget.user.id, "", "");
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
