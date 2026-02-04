import 'package:flutter/material.dart';
import 'package:medigaze_app/login_screen.dart';
import 'package:medigaze_app/model/user.dart';
import 'package:medigaze_app/screens/profile/attendance_page.dart';
import 'package:medigaze_app/screens/profile/change_password_page.dart';
import 'package:medigaze_app/screens/profile/edit_profile_page.dart';
import 'package:medigaze_app/sharepref/user_preferences.dart';
import 'package:medigaze_app/utils/app_colors.dart';

class ProfilePage extends StatefulWidget {
  final User user;

  const ProfilePage({super.key, required this.user});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}


class _ProfilePageState extends State<ProfilePage> {

  @override
    void initState() {
      super.initState();
      
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.grey,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// ---------------- PROFILE SECTION ----------------
              Container(
                  padding: const EdgeInsets.all(48),
                  decoration: BoxDecoration(
                    color: AppColors.grey,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppColors.grey_dark),
                          image: DecorationImage(
                            fit: BoxFit.cover,
                            image: widget.user.photo.isNotEmpty
                                ? NetworkImage(widget.user.photo)
                                : const AssetImage("assets/logo.png") as ImageProvider,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        widget.user.name,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                          color: AppColors.black,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        widget.user.email,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          color: AppColors.black,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => EditProfilePage(user: widget.user),
                            ),
                          );
                        },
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
                          'Edit Profile',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),


              const SizedBox(height: 12),

              /// ---------------- HISTORY SECTION ----------------
              const Text(
                "Other(s)",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: AppColors.black,
                ),
              ),

              const SizedBox(height: 12),

              _buildCard(
                icon: Icons.calendar_today,
                title: "Attendance",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          AttendancePage(user: widget.user!),
                    ),
                  );
                },
              ),

              const SizedBox(height: 12),

              _buildCard(
                icon: Icons.password,
                title: "Change Password",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          ChangePasswordPage(user: widget.user!),
                    ),
                  );
                },
              ),

              

              const SizedBox(height: 8),

              _buildCard(
                icon: Icons.logout,
                title: "Logout",
                onTap: () {
                  _showLogoutDialog();
                },
                iconColor: Colors.black,
                textColor: Colors.black,
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  /// ---------------- REUSABLE CARD ----------------
  Widget _buildCard({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    Color iconColor = AppColors.black,
    Color textColor = AppColors.black,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: Icon(icon, color: iconColor),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: textColor,
          ),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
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
              child: const Text("Cancel"),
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
}
