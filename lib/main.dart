import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'screens/dashboard_screen.dart';
import 'screens/login_screen.dart';
import 'screens/worker_dashboard_screen.dart';
import 'screens/admin_dashboard_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() =>
      _MyAppState();
}

class _MyAppState
    extends State<MyApp> {

  Widget? startScreen;

  @override
  void initState() {
    super.initState();

    checkLogin();
  }

  Future<void> checkLogin() async {

    final prefs =
        await SharedPreferences
            .getInstance();

    final email =
        prefs.getString('email');

    final role =
        prefs.getString('role');

    final userId =
        prefs.getInt('userId');

    
    if (email == null ||
        role == null ||
        userId == null) {

      setState(() {

        startScreen =
            const LoginScreen();
      });

      return;
    }

    
    if (role == "Worker") {

      final response =
          await http.get(

        Uri.parse(
          "http://localhost:5023/api/Worker/by-user/$userId",
        ),
      );

      if (response.statusCode == 200) {

        final workerData =
            jsonDecode(
                response.body);

        setState(() {

          startScreen =
              WorkerDashboardScreen(

            
            workerId:
                workerData['id'],

            email: email,
          );
        });

      } else {

        setState(() {

          startScreen =
              const LoginScreen();
        });
      }

    
    } else if (role == "Admin") {

      setState(() {

        startScreen =
            AdminDashboardScreen(
          email: email,
        );
      });

    } else {

      
      setState(() {

        startScreen =
            DashboardScreen(
          email: email,
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      title: 'Majstorluk',

      debugShowCheckedModeBanner:
          false,

      home:

          startScreen == null

              ? const Scaffold(
                  body: Center(
                    child:
                        CircularProgressIndicator(),
                  ),
                )

              : startScreen!,
    );
  }
}