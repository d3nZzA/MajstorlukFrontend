import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() =>
      _ContactScreenState();
}

class _ContactScreenState
    extends State<ContactScreen> {

  final nameController =
      TextEditingController();

  final emailController =
      TextEditingController();

  final messageController =
      TextEditingController();

  bool isLoading = false;

  Future<void> sendMessage() async {

    setState(() {
      isLoading = true;
    });

    final url = Uri.parse(
      "http://localhost:5023/api/Contact/send",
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

          "name":
              nameController.text,

          "email":
              emailController.text,

          "message":
              messageController.text,
        }),
      );

      if (response.statusCode == 200) {

        nameController.clear();

        emailController.clear();

        messageController.clear();

        ScaffoldMessenger.of(context)
            .showSnackBar(

          const SnackBar(
            content: Text(
              "Poruka uspješno poslana!",
            ),
          ),
        );

      } else {

        ScaffoldMessenger.of(context)
            .showSnackBar(

          const SnackBar(
            content: Text(
              "Greška pri slanju poruke",
            ),
          ),
        );
      }

    } catch (e) {

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(
          content: Text(
            "Server error",
          ),
        ),
      );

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
          const Color(0xFF1E293B),

      body: Center(
        child: Container(
          width: 700,

          margin:
              const EdgeInsets.all(20),

          padding:
              const EdgeInsets.all(40),

          decoration: BoxDecoration(
            color: Colors.white,

            borderRadius:
                BorderRadius.circular(
                    20),

            boxShadow: [
              BoxShadow(
                color: Colors.black
                    .withOpacity(0.08),

                blurRadius: 20,

                offset:
                    const Offset(0, 10),
              )
            ],
          ),

          child: Column(
            mainAxisSize:
                MainAxisSize.min,

            crossAxisAlignment:
                CrossAxisAlignment
                    .start,

            children: [

              
              const Text(
                "Kontaktiraj nas",

                style: TextStyle(
                  color:
                      Color(0xFF0D1B2A),

                  fontSize: 28,

                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(
                  height: 10),

              const Text(
                "Imate pitanje ili trebate majstora? Pišite nam.",

                style: TextStyle(
                  color: Colors.grey,
                ),
              ),

              const SizedBox(
                  height: 30),

              
              buildInput(
                "Ime",
                nameController,
              ),

              const SizedBox(
                  height: 15),

              buildInput(
                "Email",
                emailController,
              ),

              const SizedBox(
                  height: 15),

              buildInput(
                "Poruka",
                messageController,

                maxLines: 4,
              ),

              const SizedBox(
                  height: 25),

              
              SizedBox(
                width:
                    double.infinity,

                child:
                    ElevatedButton(

                  onPressed:
                      isLoading

                          ? null

                          : sendMessage,

                  style:
                      ElevatedButton
                          .styleFrom(
                    padding:
                        const EdgeInsets
                            .symmetric(
                      vertical: 18,
                    ),

                    backgroundColor:
                        Colors.orange,

                    shape:
                        RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius
                              .circular(
                                  12),
                    ),
                  ),

                  child: isLoading

                      ? const CircularProgressIndicator(
                          color:
                              Colors.white,
                        )

                      : const Text(
                          "Pošalji poruku",

                          style:
                              TextStyle(
                            fontSize:
                                16,

                            color:
                                Colors
                                    .white,
                          ),
                        ),
                ),
              ),

              const SizedBox(
                  height: 25),

              
              const Row(
                children: [

                  Icon(
                    Icons.email,

                    size: 18,

                    color: Colors.grey,
                  ),

                  SizedBox(width: 8),

                  Text(
                    "infomajstorlukba@gmail.com",

                    style: TextStyle(
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),

              const SizedBox(
                  height: 10),

              const Row(
                children: [

                  Icon(
                    Icons.location_on,

                    size: 18,

                    color: Colors.grey,
                  ),

                  SizedBox(width: 8),

                  Text(
                    "Sarajevo",

                    style: TextStyle(
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  
  static Widget buildInput(
    String hint,
    TextEditingController controller, {
    int maxLines = 1,
  }) {

    return TextField(
      controller: controller,

      maxLines: maxLines,

      decoration: InputDecoration(
        hintText: hint,

        filled: true,

        fillColor:
            const Color(0xFFF1F5F9),

        contentPadding:
            const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 14,
        ),

        border: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(
                  12),

          borderSide:
              BorderSide.none,
        ),
      ),
    );
  }
}