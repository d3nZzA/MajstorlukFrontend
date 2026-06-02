import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'login_screen.dart';

class VerifyEmailScreen extends StatefulWidget {

  final String email;

  const VerifyEmailScreen({
    super.key,
    required this.email,
  });

  @override
  State<VerifyEmailScreen> createState() =>
      _VerifyEmailScreenState();
}

class _VerifyEmailScreenState
    extends State<VerifyEmailScreen> {

  final codeController =
      TextEditingController();

  bool isLoading = false;

  String result = "";

  
  Future<void> verifyEmail() async {

    setState(() {
      isLoading = true;
    });

    final url = Uri.parse(
      "http://localhost:5023/api/Auth/verify-email",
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

          "email":
              widget.email,

          "code":
              codeController.text
        }),
      );

      final data =
          jsonDecode(response.body);

      if (response.statusCode == 200) {

        setState(() {
          result =
              "Email uspješno verifikovan";
        });

        Navigator.pushReplacement(
          context,

          MaterialPageRoute(
            builder: (_) =>
                const LoginScreen(),
          ),
        );

      } else {

        setState(() {
          result =
              data["message"] ??
              "Pogrešan kod";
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

  
  Future<void> resendCode() async {

    final url = Uri.parse(
      "http://localhost:5023/api/Auth/resend-code",
    );

    try {

      await http.post(

        url,

        headers: {
          "Content-Type":
              "application/json",
        },

        body: jsonEncode({

          "email":
              widget.email
        }),
      );

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(
          content: Text(
            "Novi kod poslan",
          ),
        ),
      );

    } catch (e) {

      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:
          const Color(0xFFF5F7FA),

      body: Center(
        child: SingleChildScrollView(

          child: Container(
            width: 430,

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
                          0.05),

                  blurRadius: 20,
                )
              ],
            ),

            child: Column(
              children: [

                Container(
                  padding:
                      const EdgeInsets
                          .all(18),

                  decoration:
                      BoxDecoration(
                    color: Colors.blue
                        .withOpacity(
                            0.1),

                    shape:
                        BoxShape.circle,
                  ),

                  child: const Icon(
                    Icons.email,

                    size: 40,

                    color:
                        Color(0xFFFF9800),
                  ),
                ),

                const SizedBox(
                    height: 25),

                const Text(
                  "Potvrdite email",

                  style: TextStyle(
                    fontSize: 30,

                    fontWeight:
                        FontWeight.bold,

                    color:
                        Color(0xFF0F172A),
                  ),
                ),

                const SizedBox(
                    height: 12),

                Text(
                  "Poslali smo verifikacijski kod na:\n${widget.email}",

                  textAlign:
                      TextAlign.center,

                  style: const TextStyle(
                    color: Colors.grey,

                    height: 1.5,
                  ),
                ),

                const SizedBox(
                    height: 35),

                TextField(
                  controller:
                      codeController,

                  keyboardType:
                      TextInputType.number,

                  decoration:
                      InputDecoration(
                    hintText:
                        "Unesite kod",

                    prefixIcon:
                        const Icon(
                      Icons.lock_outline,
                    ),

                    filled: true,

                    fillColor:
                        const Color(
                            0xFFF8FAFC),

                    border:
                        OutlineInputBorder(
                      borderRadius:
                          BorderRadius.circular(
                              14),

                      borderSide:
                          BorderSide.none,
                    ),
                  ),
                ),

                const SizedBox(
                    height: 25),

                SizedBox(
                  width:
                      double.infinity,

                  height: 55,

                  child:
                      ElevatedButton(

                    onPressed:
                        verifyEmail,

                    style:
                        ElevatedButton.styleFrom(
                      backgroundColor:
                          const Color(
                              0xFFFF9800),

                      shape:
                          RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(
                                14),
                      ),
                    ),

                    child: isLoading

                        ? const CircularProgressIndicator(
                            color:
                                Colors.white,
                          )

                        : const Text(
                            "Potvrdi email",

                            style:
                                TextStyle(
                              color:
                                  Colors.white,

                              fontWeight:
                                  FontWeight.bold,

                              fontSize:
                                  16,
                            ),
                          ),
                  ),
                ),

                const SizedBox(
                    height: 15),

                TextButton(
                  onPressed:
                      resendCode,

                  child: const Text(
                    "Pošalji novi kod",
                  ),
                ),

                const SizedBox(
                    height: 10),

                Text(
                  result,

                  style:
                      const TextStyle(
                    color: Colors.red,

                    fontWeight:
                        FontWeight.w500,
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}