import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../widgets/navbar.dart';
import 'dashboard_screen.dart';
import 'registration_screen.dart';
import 'admin_dashboard_screen.dart';

import 'package:majstorlukf/screens/worker_dashboard_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() =>
      _LoginScreenState();
}

class _LoginScreenState
    extends State<LoginScreen> {

  final emailController =
      TextEditingController();

  final passwordController =
      TextEditingController();

  String result = "";

  bool obscurePassword = true;

  bool isLoading = false;

  Future<void> login() async {

    setState(() {
      isLoading = true;
      result = "";
    });

    final email =
        emailController.text;

    final password =
        passwordController.text;

    final url = Uri.parse(
      "http://localhost:5023/api/Auth/login",
    );

    try {

      final response =
          await http.post(
        url,

        headers: {
          "Content-Type":
              "application/json",
        },

        body: jsonEncode({
          "email": email,

          "passwordHash":
              password,
        }),
      );

      if (response.statusCode == 200) {

        final data =
            jsonDecode(response.body);

        final role =
            data['role'];

        
        final prefs =
            await SharedPreferences
                .getInstance();

        await prefs.setString(
            'email',
            data['email']);

        await prefs.setString(
            'role',
            data['role']);

        await prefs.setInt(
            'userId',
            data['id']);

        
        await prefs.setString(
          'fullName',

          data['fullName'] ?? "",
        );

       
        if (role == "Worker") {

          final userId =
              data['id'];

          final workerResponse =
              await http.get(

            Uri.parse(
              "http://localhost:5023/api/Worker/by-user/$userId",
            ),
          );

          if (workerResponse.statusCode ==
              200) {

            final workerData =
                jsonDecode(
                    workerResponse.body);

            Navigator.pushReplacement(
              context,

              MaterialPageRoute(
                builder: (_) =>
                    WorkerDashboardScreen(

                  
                  workerId:
                      workerData['id'],

                  email:
                      data['email'],
                ),
              ),
            );
          }

       
        } else if (role == "Admin") {

          Navigator.pushReplacement(
            context,

            MaterialPageRoute(
              builder: (_) =>
                  AdminDashboardScreen(
                email:
                    data['email'],
              ),
            ),
          );

        } else {

          
          Navigator.pushReplacement(
            context,

            MaterialPageRoute(
              builder: (_) =>
                  DashboardScreen(
                email:
                    data['email'],
              ),
            ),
          );
        }

      } else {

        setState(() {
          result =
              response.body;
        });
      }

    } catch (e) {

      setState(() {
        result =
            "Greška konekcije";
      });

    } finally {

      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:
          const Color(0xFFF5F7FA),

      body: Column(
        children: [

          
          const Navbar(),

          
          Expanded(
            child: Center(
              child:
                  SingleChildScrollView(

                child: Container(
                  width: 470,

                  padding:
                      const EdgeInsets
                          .all(40),

                  decoration:
                      BoxDecoration(
                    color: Colors.white,

                    borderRadius:
                        BorderRadius
                            .circular(
                                24),

                    boxShadow: [
                      BoxShadow(
                        color: Colors
                            .black
                            .withOpacity(
                                0.06),

                        blurRadius: 25,

                        offset:
                            const Offset(
                                0, 10),
                      )
                    ],
                  ),

                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment
                            .start,

                    children: [

                      const Text(
                        "Prijava",

                        style:
                            TextStyle(
                          fontSize: 34,

                          fontWeight:
                              FontWeight
                                  .bold,

                          color: Color(
                              0xFF0D1B2A),
                        ),
                      ),

                      const SizedBox(
                          height: 10),

                      const Text(
                        "Prijavite se na svoj račun.",

                        style:
                            TextStyle(
                          fontSize: 15,

                          color:
                              Colors.grey,

                          height: 1.5,
                        ),
                      ),

                      const SizedBox(
                          height: 35),

                      const Text(
                        "Email",

                        style:
                            TextStyle(
                          fontWeight:
                              FontWeight
                                  .w600,
                        ),
                      ),

                      const SizedBox(
                          height: 10),

                      TextField(
                        controller:
                            emailController,

                        decoration:
                            InputDecoration(
                          hintText:
                              "primjerprimjer@email.com",

                          prefixIcon:
                              const Icon(
                            Icons
                                .email_outlined,
                          ),

                          filled: true,

                          fillColor:
                              const Color(
                                  0xFFF8FAFC),

                          border:
                              OutlineInputBorder(
                            borderRadius:
                                BorderRadius
                                    .circular(
                                        14),

                            borderSide:
                                BorderSide
                                    .none,
                          ),
                        ),
                      ),

                      const SizedBox(
                          height: 22),

                      const Text(
                        "Lozinka",

                        style:
                            TextStyle(
                          fontWeight:
                              FontWeight
                                  .w600,
                        ),
                      ),

                      const SizedBox(
                          height: 10),

                      TextField(
                        controller:
                            passwordController,

                        obscureText:
                            obscurePassword,

                        decoration:
                            InputDecoration(
                          hintText:
                              "Unesite lozinku",

                          prefixIcon:
                              const Icon(
                            Icons
                                .lock_outline,
                          ),

                          suffixIcon:
                              IconButton(
                            onPressed:
                                () {

                              setState(() {
                                obscurePassword =
                                    !obscurePassword;
                              });
                            },

                            icon: Icon(
                              obscurePassword
                                  ? Icons
                                      .visibility_off
                                  : Icons
                                      .visibility,
                            ),
                          ),

                          filled: true,

                          fillColor:
                              const Color(
                                  0xFFF8FAFC),

                          border:
                              OutlineInputBorder(
                            borderRadius:
                                BorderRadius
                                    .circular(
                                        14),

                            borderSide:
                                BorderSide
                                    .none,
                          ),
                        ),
                      ),

                      const SizedBox(
                          height: 18),

                      Container(
                        padding:
                            const EdgeInsets
                                .all(14),

                        decoration:
                            BoxDecoration(
                          color:
                              const Color(
                                  0xFFEFF6FF),

                          borderRadius:
                              BorderRadius
                                  .circular(
                                      14),
                        ),

                        child:
                            const Row(
                          children: [

                            Icon(
                              Icons
                                  .security,

                              color: Color(
                                  0xFF2563EB),
                            ),

                            SizedBox(
                                width:
                                    10),

                            Expanded(
                              child: Text(
                                "Unesite odgovarajuću email adresu. Istu će biti potrebno potvrditi.",

                                style:
                                    TextStyle(
                                  color: Color(
                                      0xFF1E3A8A),

                                  fontWeight:
                                      FontWeight
                                          .w500,
                                ),
                              ),
                            )
                          ],
                        ),
                      ),

                      const SizedBox(
                          height: 20),

                      if (result
                          .isNotEmpty)
                        Padding(
                          padding:
                              const EdgeInsets
                                  .only(
                                      bottom:
                                          15),

                          child: Text(
                            result,

                            style:
                                const TextStyle(
                              color:
                                  Colors
                                      .red,

                              fontWeight:
                                  FontWeight
                                      .w600,
                            ),
                          ),
                        ),

                      SizedBox(
                        width: double.infinity,

                        height: 55,

                        child:
                            ElevatedButton(
                          onPressed:
                              login,

                          style:
                              ElevatedButton
                                  .styleFrom(
                            backgroundColor:
                                const Color(0xFFFF9800),

                            shape:
                                RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius
                                      .circular(
                                          14),
                            ),
                          ),

                          child:
                              isLoading

                                  ? const CircularProgressIndicator(
                                      color:
                                          Colors.white,
                                    )

                                  : const Text(
                                      "Prijava",

                                      style:
                                          TextStyle(
                                        color:
                                            Colors.white,

                                        fontSize:
                                            16,

                                        fontWeight:
                                            FontWeight.bold,
                                      ),
                                    ),
                        ),
                      ),

                      const SizedBox(
                          height: 20),

                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment
                                .center,

                        children: [

                          const Text(
                            "Nemate račun?",

                            style:
                                TextStyle(
                              color:
                                  Colors.grey,
                            ),
                          ),

                          TextButton(
                            onPressed:
                                () {

                              Navigator.push(
                                context,

                                MaterialPageRoute(
                                  builder:
                                      (_) =>
                                          const RegisterScreen(),
                                ),
                              );
                            },

                            child:
                                const Text(
                              "Registracija",

                              style:
                                  TextStyle(
                                color: const Color(0xFFFF9800),

                                fontWeight:
                                    FontWeight
                                        .bold,
                              ),
                            ),
                          )
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}