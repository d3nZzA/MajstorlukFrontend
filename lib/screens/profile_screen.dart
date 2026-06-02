import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../widgets/navbar.dart';
import '../widgets/footer.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({
    super.key,
  });

  @override
  State<ProfileScreen> createState() =>
      _ProfileScreenState();
}

class _ProfileScreenState
    extends State<ProfileScreen> {

  String fullName = "";

  String email = "";

  String role = "";

  @override
  void initState() {
    super.initState();

    loadUser();
  }

  Future<void> loadUser() async {

    final prefs =
        await SharedPreferences
            .getInstance();

    setState(() {

      fullName =
          prefs.getString(
                  'fullName') ??
              "Korisnik";

      email =
          prefs.getString(
                  'email') ??
              "";

      role =
          prefs.getString(
                  'role') ??
              "";
    });
  }

  Widget infoCard(
    String title,
    String value,
    IconData icon,
  ) {

    return Container(
      width: double.infinity,

      padding:
          const EdgeInsets.all(
              22),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius:
            BorderRadius.circular(
                18),

        boxShadow: [
          BoxShadow(
            color: Colors.black
                .withOpacity(
                    0.05),

            blurRadius: 12,
          )
        ],
      ),

      child: Row(
        children: [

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

            child: Icon(
              icon,

              color:
                  const Color(
                      0xFFFF9800),
            ),
          ),

          const SizedBox(
              width: 18),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment
                      .start,

              children: [

                Text(
                  title,

                  style:
                      const TextStyle(
                    color:
                        Colors.grey,

                    fontSize: 14,
                  ),
                ),

                const SizedBox(
                    height: 6),

                Text(
                  value,

                  style:
                      const TextStyle(
                    fontSize: 18,

                    fontWeight:
                        FontWeight
                            .bold,
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  @override
  Widget build(
      BuildContext context) {

    return Scaffold(
      backgroundColor:
          const Color(0xFFF8FAFC),

      body: Column(
        children: [

          const Navbar(),

          Expanded(
            child:
                SingleChildScrollView(

              child: Column(
                children: [

                  
                  Container(
                    width:
                        double.infinity,

                    padding:
                        const EdgeInsets
                            .symmetric(
                      horizontal: 60,
                      vertical: 60,
                    ),

                    decoration:
                        const BoxDecoration(
                      gradient:
                          LinearGradient(
                        colors: [
                          Color(
                              0xFFFF9800),
                          Color(
                              0xFFFF9800),
                        ],

                        begin:
                            Alignment
                                .topLeft,

                        end: Alignment
                            .bottomRight,
                      ),
                    ),

                    child: Column(
                      children: [

                        const CircleAvatar(
                          radius: 52,

                          backgroundColor:
                              Colors.white,

                          child: Icon(
                            Icons.person,

                            size: 60,

                            color: Color(
                                0xFFFF9800),
                          ),
                        ),

                        const SizedBox(
                            height: 18),

                        Text(
                          fullName,

                          style:
                              const TextStyle(
                            color:
                                Colors.white,

                            fontSize: 32,

                            fontWeight:
                                FontWeight
                                    .bold,
                          ),
                        ),

                        const SizedBox(
                            height: 10),

                        Text(
                          email,

                          style:
                              const TextStyle(
                            color:
                                Colors.white70,

                            fontSize: 17,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(
                      height: 45),

                  Padding(
                    padding:
                        const EdgeInsets
                            .symmetric(
                      horizontal: 60,
                    ),

                    child: Column(
                      children: [

                        infoCard(
                          "Ime i prezime",

                          fullName,

                          Icons.person,
                        ),

                        const SizedBox(
                            height: 20),

                        infoCard(
                          "Email",

                          email,

                          Icons.email,
                        ),

                        const SizedBox(
                            height: 20),

                        infoCard(
                          "Role",

                          role,

                          Icons.badge,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(
                      height: 60),

                  const Footer(),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}