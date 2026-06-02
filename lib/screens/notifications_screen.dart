import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import '../widgets/navbar.dart';
import '../widgets/footer.dart';

class NotificationsScreen extends StatefulWidget {

  final int userId;

  const NotificationsScreen({
    super.key,
    required this.userId,
  });

  @override
  State<NotificationsScreen> createState() =>
      _NotificationsScreenState();
}

class _NotificationsScreenState
    extends State<NotificationsScreen> {

  List notifications = [];

  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    fetchNotifications();
  }

  Future<void> fetchNotifications() async {

    final url = Uri.parse(
      "http://127.0.0.1:5023/api/Notification/user/${widget.userId}",
    );

    try {

      final response =
          await http.get(url);

      if (response.statusCode == 200) {

        setState(() {

          notifications =
              jsonDecode(response.body);

          isLoading = false;
        });
      }

    } catch (e) {

      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:
          const Color(0xFFF8FAFC),

      body: Column(
        children: [

          const Navbar(),

          Expanded(
            child:
                SingleChildScrollView(

              child: Padding(
                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 60,
                  vertical: 40,
                ),

                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,

                  children: [

                    const Text(
                      "Notifikacije",

                      style: TextStyle(
                        fontSize: 36,

                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    const SizedBox(
                        height: 30),

                    if (isLoading)

                      const Center(
                        child:
                            CircularProgressIndicator(),
                      )

                    else if (notifications.isEmpty)

                      const Center(
                        child: Padding(
                          padding:
                              EdgeInsets.all(
                                  40),

                          child: Text(
                            "Nemate notifikacija",
                          ),
                        ),
                      )

                    else

                      Column(
                        children:
                            notifications.map((n) {

                          return Container(
                            width: double.infinity,

                            margin:
                                const EdgeInsets.only(
                              bottom: 20,
                            ),

                            padding:
                                const EdgeInsets.all(
                                    24),

                            decoration:
                                BoxDecoration(
                              color: Colors.white,

                              borderRadius:
                                  BorderRadius
                                      .circular(
                                          18),

                              boxShadow: [
                                BoxShadow(
                                  color: Colors
                                      .black
                                      .withOpacity(
                                          0.05),

                                  blurRadius: 10,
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
                                        Colors.blue
                                            .withOpacity(
                                                0.1),

                                    shape:
                                        BoxShape
                                            .circle,
                                  ),

                                  child:
                                      const Icon(
                                    Icons
                                        .notifications,

                                    color:
                                        const Color(0xFFFF9800),
                                  ),
                                ),

                                const SizedBox(
                                    width: 20),

                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment
                                            .start,

                                    children: [

                                      Text(
                                        n['message']
                                            .toString(),

                                        style:
                                            const TextStyle(
                                          fontSize:
                                              16,

                                          fontWeight:
                                              FontWeight
                                                  .w600,
                                        ),
                                      ),

                                      const SizedBox(
                                          height:
                                              6),

                                      Text(
                                        n['createdAt']
                                            .toString(),

                                        style:
                                            const TextStyle(
                                          color:
                                              Colors.grey,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          );
                        }).toList(),
                      ),

                    const SizedBox(height: 60),

                    const Footer(),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}