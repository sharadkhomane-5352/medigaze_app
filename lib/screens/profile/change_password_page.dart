import 'package:flutter/material.dart';
import 'package:medigaze_app/model/user.dart';
import 'package:medigaze_app/screens/profile/profile_page.dart';
import 'package:medigaze_app/utils/app_colors.dart';
import 'package:medigaze_app/view_model/change_password_view_model.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ChangePasswordPage extends StatefulWidget {
  final User user;

  const ChangePasswordPage({
    super.key,
    required this.user,
  });

  @override
  State<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends State<ChangePasswordPage> {
  
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  bool isPasswordVisible = false;
  bool isConfirmPasswordVisible = false;

  Future<void> _handleChangePassword(ChangePasswordViewModel viewModel) async {
  
    String password = passwordController.text.trim();
    String confirmPassword = confirmPasswordController.text.trim();

    if (password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please enter passwordr")),
      );
    }else if (password.length < 8 && password.length > 15) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Password should be be less than 15  character & greter than 8 character")),
      );
    }else if (password != confirmPassword) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Passwords do not match")));
    } else {
      final viewModel = context.read<ChangePasswordViewModel>();
      int userId = widget.user.id;
      await viewModel.changePassword(
        userId,
        password,
      );

      final response = viewModel.response;

      if (!mounted) return;

      if (response != null && response.success == true) {

        final prefs = await SharedPreferences.getInstance();

        bool _isRememberMe = prefs.getBool('remember_me') ?? false;
        if (_isRememberMe) {
          await prefs.setString('saved_password', password);
        }

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(response?.message ?? "Change Password Failed"),
            backgroundColor: AppColors.teal,
          ),
        );
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => ProfilePage(user: widget.user!)),
        );
      } else {
         ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(response?.message ?? "Login Failed"),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {

    final authViewModel = Provider.of<ChangePasswordViewModel>(context);
    return Scaffold(
        backgroundColor: AppColors.grey,
        appBar: AppBar(
        title: const Text("Change Password" , style: TextStyle(color: AppColors.white)),
        backgroundColor: AppColors.green,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.white,),
          onPressed: () => Navigator.pop(context),
        ),
      ),
        body: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [

              TextField(
                controller: passwordController,
                obscureText: !isPasswordVisible,
                decoration: InputDecoration(
                  labelText: "Password",
                  prefixIcon: Icon(Icons.lock),
                  suffixIcon: IconButton(
                    icon: Icon(
                      isPasswordVisible
                          ? Icons.visibility
                          : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() {
                        isPasswordVisible = !isPasswordVisible;
                      });
                    },
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              SizedBox(height: 10),

              TextField(
                controller: confirmPasswordController,
                obscureText: !isConfirmPasswordVisible,
                decoration: InputDecoration(
                  labelText: "Confirm Password",
                  prefixIcon: Icon(Icons.lock),
                  suffixIcon: IconButton(
                    icon: Icon(
                      isConfirmPasswordVisible
                          ? Icons.visibility
                          : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() {
                        isConfirmPasswordVisible = !isConfirmPasswordVisible;
                      });
                    },
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              SizedBox(height: 20),

              authViewModel.isLoading
                  ? const CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(AppColors.green), 
                )
                : ElevatedButton(
              onPressed: () => _handleChangePassword(authViewModel),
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
                "Change Password",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            ],
          ),
        ),
      );
  }

}
