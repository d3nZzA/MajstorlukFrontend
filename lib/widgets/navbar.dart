import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../screens/contact_screen.dart';
import '../screens/login_screen.dart';
import '../screens/about_screen.dart';
import '../screens/dashboard_screen.dart';
import '../screens/services_screen.dart';
import '../screens/workers_screen.dart';
import '../screens/registration_screen.dart';
import '../screens/admin_dashboard_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/notifications_screen.dart';

class Navbar extends StatefulWidget {
  const Navbar({super.key});

  @override
  State<Navbar> createState() =>
      _NavbarState();
}

class _NavbarState
    extends State<Navbar> {

  String role = "";

  bool isLoggedIn = false;

  @override
  void initState() {
    super.initState();

    loadUser();
  }

  Future<void> loadUser() async {

    final prefs =
        await SharedPreferences
            .getInstance();

    final savedRole =
        prefs.getString('role');

    setState(() {

      role = savedRole ?? "";

      isLoggedIn =
          savedRole != null;
    });
  }

  
  void goHome(BuildContext context) {

    Navigator.pushAndRemoveUntil(
      context,

      MaterialPageRoute(
        builder: (_) =>
            const DashboardScreen(
          email: "",
        ),
      ),

      (route) => false,
    );
  }

  
  Future<void> logout(
      BuildContext context) async {

    final prefs =
        await SharedPreferences
            .getInstance();

    await prefs.clear();

    Navigator.pushAndRemoveUntil(
      context,

      MaterialPageRoute(
        builder: (_) =>
            const LoginScreen(),
      ),

      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {

    return Container(
      padding:
          const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 4,
      ),

      decoration: BoxDecoration(
        color:
            const Color(0xFF0D1B2A),

        border: Border(
          bottom: BorderSide(
            color: Colors.orange
                .withOpacity(0.08),

            width: 1.2,
          ),
        ),

        gradient:
            const LinearGradient(
          colors: [
            Color(0xFF0D1B2A),
            Color(0xFF132238),
          ],

          begin:
              Alignment.topLeft,

          end:
              Alignment.bottomRight,
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.black
                .withOpacity(0.20),

            blurRadius: 25,

            offset:
                const Offset(0, 10),
          ),
        ],
      ),

      child: Row(
        mainAxisAlignment:
            MainAxisAlignment
                .spaceBetween,

        children: [

          
          GestureDetector(
            onTap: () =>
                goHome(context),

            child: MouseRegion(
              cursor:
                  SystemMouseCursors
                      .click,

              child: Row(
                children: [

                  const Icon(
                    Icons.handyman,

                    color:
                        Colors.orange,

                    size: 34,
                  ),

                  const SizedBox(
                      width: 10),

                  const Text(
                    "majstorluk",

                    style: TextStyle(
                      color:
                          Colors.white,

                      fontSize: 24,

                      fontWeight:
                          FontWeight
                              .bold,

                      letterSpacing:
                          0.5,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 
          Row(
            children: [

              _navItem(
                  context,
                  "Početna"),

              _navItem(
                  context,
                  "Usluge"),

              _navItem(
                  context,
                  "Majstori"),

              _navItem(
                  context,
                  "O nama"),

              _navItem(
                  context,
                  "Kontakt"),

              const SizedBox(
                  width: 14),

             
              if (isLoggedIn)

                MouseRegion(
                  cursor:
                      SystemMouseCursors
                          .click,

                  child: GestureDetector(

                    onTap: () {

                      Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (_) =>
                              const NotificationsScreen(
                            userId: 1,
                          ),
                        ),
                      );
                    },

                    child: Container(
                      padding:
                          const EdgeInsets
                              .all(9),

                      decoration:
                          BoxDecoration(
                        color: Colors
                            .white
                            .withOpacity(
                                0.06),

                        borderRadius:
                            BorderRadius
                                .circular(
                                    12),

                        
                      ),

                      child:
                          const Icon(
                        Icons
                            .notifications,

                        color:
                            Colors.orange,

                        size: 20,
                      ),
                    ),
                  ),
                ),

              const SizedBox(
                  width: 10),

              
              if (isLoggedIn)

                GestureDetector(

                  onTap: () {

                    if (role ==
                        "Admin") {

                      Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (_) =>
                              const AdminDashboardScreen(
                            email: "",
                          ),
                        ),
                      );

                    } else {

                      Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (_) =>
                              const ProfileScreen(),
                        ),
                      );
                    }
                  },

                  child: MouseRegion(
                    cursor:
                        SystemMouseCursors
                            .click,

                    child: Container(
                      padding:
                          const EdgeInsets
                              .symmetric(
                        horizontal:
                            14,

                        vertical: 8,
                      ),

                      decoration:
                          BoxDecoration(
                        color:
                            Colors.orange,

                        borderRadius:
                            BorderRadius
                                .circular(
                                    12),
                      ),

                      child: Text(

                        (role == "Client" ||
                         role == "User" ||
                         role == "Worker")

                            ? "Profil"

                            : role,

                        style:
                            const TextStyle(
                          color:
                              Colors.white,

                          fontWeight:
                              FontWeight
                                  .bold,
                        ),
                      ),
                    ),
                  ),
                ),

              const SizedBox(
                  width: 10),

              
              if (!isLoggedIn) ...[

                MouseRegion(
                  cursor:
                      SystemMouseCursors
                          .click,

                  child:
                      OutlinedButton(
                    onPressed: () {

                      Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (_) =>
                              const LoginScreen(),
                        ),
                      );
                    },

                    style:
                        OutlinedButton
                            .styleFrom(
                      foregroundColor:
                          Colors.white,

                      side:
                          const BorderSide(
                        color: Color
                            .fromARGB(
                          255,
                          40,
                          87,
                          189,
                        ),
                      ),

                      backgroundColor:
                          const Color(
                              0xFF2563EB),

                      padding:
                          const EdgeInsets
                              .symmetric(
                        horizontal:
                            18,

                        vertical: 9,
                      ),

                      shape:
                          RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius
                                .circular(
                                    12),
                      ),
                    ),

                    child: const Text(
                      "Prijava",

                      style: TextStyle(
                        color:
                            Colors.white,

                        fontWeight:
                            FontWeight
                                .w600,

                        letterSpacing:
                            0.3,
                      ),
                    ),
                  ),
                ),

                const SizedBox(
                    width: 7),

                MouseRegion(
                  cursor:
                      SystemMouseCursors
                          .click,

                  child:
                      ElevatedButton(
                    onPressed: () {

                      Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (_) =>
                              const RegisterScreen(),
                        ),
                      );
                    },

                    style:
                        ElevatedButton
                            .styleFrom(
                      elevation: 0,

                      backgroundColor:
                          Colors.orange,

                      padding:
                          const EdgeInsets
                              .symmetric(
                        horizontal:
                            20,

                        vertical: 9,
                      ),

                      shape:
                          RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius
                                .circular(
                                    12),
                      ),
                    ),

                    child: const Text(
                      "Registracija",

                      style: TextStyle(
                        color:
                            Colors.white,

                        fontWeight:
                            FontWeight
                                .bold,

                        letterSpacing:
                            0.3,
                      ),
                    ),
                  ),
                ),
              ],

              
              if (isLoggedIn)

                MouseRegion(
                  cursor:
                      SystemMouseCursors
                          .click,

                  child:
                      ElevatedButton
                          .icon(

                    onPressed: () {
                      logout(context);
                    },

                    style:
                        ElevatedButton
                            .styleFrom(
                      backgroundColor:
                          Colors.red,

                      padding:
                          const EdgeInsets
                              .symmetric(
                        horizontal:
                            18,

                        vertical: 10,
                      ),

                      shape:
                          RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius
                                .circular(
                                    12),
                      ),
                    ),

                    icon: const Icon(
                      Icons.logout,

                      color:
                          Colors.white,
                    ),

                    label: const Text(
                      "Odjava",

                      style: TextStyle(
                        color:
                            Colors.white,

                        fontWeight:
                            FontWeight
                                .bold,
                      ),
                    ),
                  ),
                ),
            ],
          )
        ],
      ),
    );
  }

  Widget _navItem(
      BuildContext context,
      String text) {

    return Padding(
      padding:
          const EdgeInsets.symmetric(
              horizontal: 3),

      child: _HoverNavItem(
        text: text,

        onTap: () {

          if (text == "Kontakt") {

            Navigator.push(
              context,

              MaterialPageRoute(
                builder: (_) =>
                    const ContactScreen(),
              ),
            );
          }

          if (text == "O nama") {

            Navigator.push(
              context,

              MaterialPageRoute(
                builder: (_) =>
                    const AboutScreen(),
              ),
            );
          }

          if (text == "Usluge") {

            Navigator.push(
              context,

              MaterialPageRoute(
                builder: (_) =>
                    const ServicesScreen(),
              ),
            );
          }

          if (text == "Majstori") {

            Navigator.push(
              context,

              MaterialPageRoute(
                builder: (_) =>
                    const WorkersScreen(),
              ),
            );
          }

          if (text == "Početna") {

            goHome(context);
          }
        },
      ),
    );
  }
}


class _HoverNavItem
    extends StatefulWidget {

  final String text;

  final VoidCallback onTap;

  const _HoverNavItem({
    required this.text,
    required this.onTap,
  });

  @override
  State<_HoverNavItem>
      createState() =>
          _HoverNavItemState();
}

class _HoverNavItemState
    extends State<_HoverNavItem> {

  bool isHovered = false;

  @override
  Widget build(BuildContext context) {

    return MouseRegion(
      cursor:
          SystemMouseCursors.click,

      onEnter: (_) {

        setState(() =>
            isHovered = true);
      },

      onExit: (_) {

        setState(() =>
            isHovered = false);
      },

      child: GestureDetector(
        onTap: widget.onTap,

        child: AnimatedContainer(
          duration:
              const Duration(
                  milliseconds: 180),

          padding:
              const EdgeInsets
                  .symmetric(
            horizontal: 13,
            vertical: 7,
          ),

          decoration: BoxDecoration(
            color: isHovered
                ? Colors.orange
                    .withOpacity(
                        0.12)
                : Colors.transparent,

            borderRadius:
                BorderRadius
                    .circular(12),

            border: Border.all(
              color: isHovered
                  ? Colors.orange
                      .withOpacity(
                          0.30)
                  : Colors.transparent,
            ),
          ),

          child:
              AnimatedDefaultTextStyle(
            duration:
                const Duration(
                    milliseconds:
                        180),

            style: TextStyle(
              color: isHovered
                  ? Colors.orange
                  : Colors.white,

              fontSize: 14,

              fontWeight:
                  FontWeight.w600,
            ),

            child:
                Text(widget.text),
          ),
        ),
      ),
    );
  }
}