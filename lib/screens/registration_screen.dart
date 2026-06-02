import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import '../widgets/navbar.dart';
import '../screens/login_screen.dart';
import '../screens/verify_email_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() =>
      _RegisterScreenState();
}

class _RegisterScreenState
    extends State<RegisterScreen> {

  final nameController =
      TextEditingController();

  final emailController =
      TextEditingController();

  final passwordController =
      TextEditingController();

  final confirmPasswordController =
      TextEditingController();

  final phoneController =
      TextEditingController();

  bool obscurePassword = true;

  bool obscureConfirmPassword = true;

  String result = "";

  bool isLoading = false;

 
  String selectedRole = "User";

  Future<void> register() async {

    if (passwordController.text !=
        confirmPasswordController.text) {

      setState(() {
        result =
            "Lozinke se ne podudaraju";
      });

      return;
    }

    setState(() {
      isLoading = true;
    });

    final url = Uri.parse(
      "http://localhost:5023/api/Auth/register",
    );

    try {

      final response = await http.post(
        url,

        headers: {
          "Content-Type":
              "application/json",
        },

        body: jsonEncode({

          "fullName":
              nameController.text,

          "email":
              emailController.text,

          "passwordHash":
              passwordController.text,

          "phoneNumber":
              phoneController.text,

          "role":
              selectedRole
        }),
      );

      final data =
          jsonDecode(response.body);

      if (response.statusCode == 200) {

        setState(() {
          result =
              "Kod poslan na email";
        });

        
        Navigator.push(

          context,

          MaterialPageRoute(
            builder: (_) =>
                VerifyEmailScreen(

              email:
                  emailController.text,
            ),
          ),
        );

      } else {

        setState(() {
          result =
              data["message"] ??
              "Greška pri registraciji";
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
                  width: 480,

                  padding:
                      const EdgeInsets.all(
                          40),

                  decoration:
                      BoxDecoration(
                    color: Colors.white,

                    borderRadius:
                        BorderRadius.circular(
                            24),

                    boxShadow: [
                      BoxShadow(
                        color: Colors.black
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
                        "Kreiraj račun",

                        style: TextStyle(
                          fontSize: 34,

                          fontWeight:
                              FontWeight.bold,

                          color:
                              Color(0xFF0D1B2A),
                        ),
                      ),

                      const SizedBox(
                          height: 10),

                      const Text(
                        "Registruj se.",

                        style: TextStyle(
                          fontSize: 15,

                          color: Colors.grey,

                          height: 1.5,
                        ),
                      ),

                      const SizedBox(
                          height: 35),

                      
                      const Text(
                        "Odaberi ulogu",

                        style: TextStyle(
                          fontWeight:
                              FontWeight.w600,
                        ),
                      ),

                      const SizedBox(
                          height: 10),

                      Container(
                        padding:
                            const EdgeInsets
                                .symmetric(
                          horizontal: 16,
                        ),

                        decoration:
                            BoxDecoration(
                          color:
                              const Color(
                                  0xFFF8FAFC),

                          borderRadius:
                              BorderRadius
                                  .circular(
                                      14),
                        ),

                        child:
                            DropdownButtonHideUnderline(
                          child:
                              DropdownButton<
                                  String>(

                            value:
                                selectedRole,

                            isExpanded: true,

                            items: const [

                              DropdownMenuItem(
                                value: "User",

                                child: Text(
                                  "Obični korisnik",
                                ),
                              ),

                              DropdownMenuItem(
                                value:
                                    "Worker",

                                child: Text(
                                  "Majstor",
                                ),
                              ),
                            ],

                            onChanged:
                                (value) {

                              setState(() {

                                selectedRole =
                                    value!;
                              });
                            },
                          ),
                        ),
                      ),

                      const SizedBox(
                          height: 22),

                      
                      const Text(
                        "Ime i prezime",

                        style: TextStyle(
                          fontWeight:
                              FontWeight.w600,
                        ),
                      ),

                      const SizedBox(
                          height: 10),

                      TextField(
                        controller:
                            nameController,

                        decoration:
                            InputDecoration(
                          hintText:
                              "Unesite ime i prezime",

                          prefixIcon:
                              const Icon(
                            Icons
                                .person_outline,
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
                                BorderSide.none,
                          ),
                        ),
                      ),

                      const SizedBox(
                          height: 22),

                      
                      const Text(
                        "Email",

                        style: TextStyle(
                          fontWeight:
                              FontWeight.w600,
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
                                BorderSide.none,
                          ),
                        ),
                      ),

                      const SizedBox(
                          height: 22),

                      
                      const Text(
                        "Broj telefona",

                        style: TextStyle(
                          fontWeight:
                              FontWeight.w600,
                        ),
                      ),

                      const SizedBox(
                          height: 10),

                      TextField(
                        controller:
                            phoneController,

                        decoration:
                            InputDecoration(
                          hintText:
                              "+387 61 000 000",

                          prefixIcon:
                              const Icon(
                            Icons.phone_outlined,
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
                                BorderSide.none,
                          ),
                        ),
                      ),

                      const SizedBox(
                          height: 22),

                      
                      const Text(
                        "Lozinka",

                        style: TextStyle(
                          fontWeight:
                              FontWeight.w600,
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
                            Icons.lock_outline,
                          ),

                          suffixIcon:
                              IconButton(
                            onPressed: () {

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
                                BorderSide.none,
                          ),
                        ),
                      ),

                      const SizedBox(
                          height: 22),

                      
                      const Text(
                        "Potvrdi lozinku",

                        style: TextStyle(
                          fontWeight:
                              FontWeight.w600,
                        ),
                      ),

                      const SizedBox(
                          height: 10),

                      TextField(
                        controller:
                            confirmPasswordController,

                        obscureText:
                            obscureConfirmPassword,

                        decoration:
                            InputDecoration(
                          hintText:
                              "Ponovo unesite lozinku",

                          prefixIcon:
                              const Icon(
                            Icons.lock_outline,
                          ),

                          suffixIcon:
                              IconButton(
                            onPressed: () {

                              setState(() {

                                obscureConfirmPassword =
                                    !obscureConfirmPassword;
                              });
                            },

                            icon: Icon(
                              obscureConfirmPassword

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
                                BorderSide.none,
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

                        child: Row(
                          children: [

                            const Icon(
                              Icons.security,

                              color:
                                  Color(
                                      0xFF2563EB),
                            ),

                            const SizedBox(
                                width: 10),

                            Expanded(
                              child: Text(

                                selectedRole ==
                                        "Worker"

                                    ? "Unesite odgovarajuću email adresu. Istu će biti potrebno potvrditi."

                                    : "Unesite odgovarajuću email adresu. Istu će biti potrebno potvrditi..",

                                style:
                                    const TextStyle(
                                  color:
                                      Color(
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
                          height: 28),

                      
                      SizedBox(
                        width:
                            double.infinity,

                        height: 55,

                        child:
                            ElevatedButton(
                          onPressed:
                              register,

                          style:
                              ElevatedButton
                                  .styleFrom(
                            backgroundColor:
                                const Color(
                                    0xFFFF9800),

                            shape:
                                RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius
                                      .circular(
                                          14),
                            ),
                          ),

                          child: isLoading

                              ? const CircularProgressIndicator(
                                  color:
                                      Colors.white,
                                )

                              : const Text(
                                  "Registruj se",

                                  style:
                                      TextStyle(
                                    color:
                                        Colors
                                            .white,

                                    fontSize:
                                        16,

                                    fontWeight:
                                        FontWeight
                                            .bold,
                                  ),
                                ),
                        ),
                      ),

                      const SizedBox(
                          height: 15),

                      Center(
                        child: Text(
                          result,

                          style:
                              const TextStyle(
                            color: Colors.red,

                            fontWeight:
                                FontWeight
                                    .w500,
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
                            "Već imate račun?",

                            style: TextStyle(
                              color:
                                  Colors.grey,
                            ),
                          ),

                          TextButton(
                            onPressed: () {

                              Navigator.push(
                                context,

                                MaterialPageRoute(
                                  builder: (_) =>
                                      const LoginScreen(),
                                ),
                              );
                            },

                            child: const Text(
                              "Prijava",

                              style: TextStyle(
                                color:
                                    Color(
                                        0xFF2563EB),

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