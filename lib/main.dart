import 'package:flutter/material.dart';
import 'package:medigaze_app/splash_screen.dart';
import 'package:medigaze_app/view_model/add_task_view_model.dart';
import 'package:medigaze_app/view_model/change_password_view_model.dart';
import 'package:medigaze_app/view_model/delete_item_view_model.dart';
import 'package:medigaze_app/view_model/login_view_model.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LoginViewModel()),
        ChangeNotifierProvider(create: (_) => ChangePasswordViewModel()),
        ChangeNotifierProvider(create: (_) => DeleteItemViewModel()),
        ChangeNotifierProvider(create: (_) => AddTaskViewModel()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: SplashScreen(),
    );
  }
}