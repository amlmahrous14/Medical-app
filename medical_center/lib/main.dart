// main.dart
import 'package:flutter/material.dart';
import 'presentation/ui/onboarding/onboarding_screen.dart';
import 'presentation/ui/auth/login_screen.dart';
import 'presentation/ui/auth/signup_screen.dart';
import 'presentation/ui/home/home_screen.dart';
import 'presentation/ui/profile/user_profile_screen.dart';
import 'presentation/ui/profile/edit_profile_screen.dart';
import 'presentation/ui/home/doctor_list_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Medical Center',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      initialRoute: '/', // الشاشة الأولى عند تشغيل التطبيق
      routes: {
        '/': (context) =>  OnboardingScreen(),
        '/login': (context) =>  LoginScreen(),
        '/signup': (context) =>  SignupScreen(),
        '/home': (context) =>  HomeScreen(),
        '/profile': (context) =>  UserProfileScreen(),
        '/edit-profile': (context) =>  EditProfileScreen(),
        '/doctors': (context) =>  DoctorListScreen(),
      },
    );
  }
}