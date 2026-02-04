import 'package:flutter/material.dart';
import 'package:medigaze_app/login_screen.dart';
import 'package:medigaze_app/model/user.dart';
import 'package:medigaze_app/screens/appointment/appointments_page.dart';
import 'package:medigaze_app/screens/home_page.dart';
import 'package:medigaze_app/screens/patient/patients_page.dart';
import 'package:medigaze_app/screens/profile/profile_page.dart';
import 'package:medigaze_app/screens/task/tasks_page.dart';
import 'package:medigaze_app/screens/notification_page.dart';
import 'package:medigaze_app/sharepref/user_preferences.dart';
import 'package:medigaze_app/utils/app_colors.dart';

class MainScreen extends StatefulWidget {
  final User user;

  const MainScreen({super.key, required this.user});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;
  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    print("Welcome logged in user id: ${widget.user.id}");
    print("Welcome logged in user name: ${widget.user.name}");

    _screens = [
      HomePage(user: widget.user),
      ProfilePage(user: widget.user),
      AppointmentsPage(user: widget.user),
      PatientsPage(user: widget.user),
      TasksPage(user: widget.user),
    ];
  }

  // ---------------- LOGOUT LOGIC ----------------
  Future<void> _handleLogout() async {
    await user_preferences().logout();

    if (mounted) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => LoginScreen()),
        (route) => false,
      );
    }
  }

  void _showLogoutDialog() {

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
              Icon(Icons.warning, color: AppColors.green),
              SizedBox(width: 8),
              Text("Logout"),
            ],
          ),
          content: const Text(
            "Are you sure you want to logout?",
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
              onPressed: _handleLogout,
              child: const Text(
                "Logout",
                style: TextStyle(color: AppColors.green),
              ),
            ),
          ],
        );
      },
    );


  }

  // ---------------- UI ----------------
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        _showLogoutDialog();
        return false; // ⛔ prevent default back behavior
      },
      child: Scaffold(
        appBar: AppBar(
          toolbarHeight: 80,
          backgroundColor: AppColors.green,
          elevation: 1,
          automaticallyImplyLeading: false,
          title: Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: AppColors.white,
                child: Text(
                  widget.user.name[0].toUpperCase(),
                  style: const TextStyle(
                    color: AppColors.green,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.user.name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.white,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      widget.user.qualifications,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.notifications, color: AppColors.white),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        NotificationPage(user: widget.user),
                  ),
                );
              },
            ),
            IconButton(
              icon: const Icon(Icons.logout_rounded, color: AppColors.white),
              onPressed: _showLogoutDialog,
            ),
          ],
        ),

        body: IndexedStack(
          index: _selectedIndex,
          children: _screens,
        ),

        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          currentIndex: _selectedIndex,
          selectedItemColor: AppColors.green,
          unselectedItemColor: AppColors.black,
          onTap: (index) {
            setState(() => _selectedIndex = index);
          },
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
            BottomNavigationBarItem(
                icon: Icon(Icons.calendar_today), label: "Appointment(s)"),
            BottomNavigationBarItem(
                icon: Icon(Icons.people), label: "Patient(s)"),
            BottomNavigationBarItem(icon: Icon(Icons.notes), label: "Task(s)"),
          ],
        ),
      ),
    );
  }
}
