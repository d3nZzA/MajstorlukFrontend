import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import '../widgets/footer.dart';
import '../widgets/navbar.dart';

class WorkerDashboardScreen extends StatefulWidget {

  final int workerId;

  final String email;

  const WorkerDashboardScreen({
    super.key,
    required this.workerId,
    required this.email,
  });

  @override
  State<WorkerDashboardScreen> createState() =>
      _WorkerDashboardScreenState();
}

class _WorkerDashboardScreenState
    extends State<WorkerDashboardScreen> {

  List bookings = [];

  bool isLoading = true;

  final descriptionController =
      TextEditingController();

  final locationController =
      TextEditingController();

  final phoneController =
      TextEditingController();

  final imageController =
      TextEditingController();

  @override
  void initState() {
    super.initState();

    fetchBookings();

    fetchWorkerProfile();
  }

  Future<void> fetchWorkerProfile() async {

    final url = Uri.parse(
      "http://127.0.0.1:5023/api/Worker/by-user/${widget.workerId}",
    );

    try {

      final response =
          await http.get(url);

      if (response.statusCode == 200) {

        final data =
            jsonDecode(response.body);

        setState(() {

          descriptionController.text =
              data['description'] ?? "";

          locationController.text =
              data['location'] ?? "";

          phoneController.text =
              data['phoneNumber'] ?? "";

          imageController.text =
              data['profileImageUrl'] ?? "";
        });
      }

    } catch (e) {}
  }

  Future<void> updateProfile() async {

    final url = Uri.parse(
      "http://127.0.0.1:5023/api/Worker/update/${widget.workerId}",
    );

    await http.put(
      url,

      headers: {
        "Content-Type":
            "application/json",
      },

      body: jsonEncode({

        "description":
            descriptionController.text,

        "location":
            locationController.text,

        "phoneNumber":
            phoneController.text,

        "profileImageUrl":
            imageController.text,
      }),
    );

    ScaffoldMessenger.of(context)
        .showSnackBar(

      const SnackBar(
        content: Text(
          "Profil ažuriran",
        ),
      ),
    );
  }

  Future<void> fetchBookings() async {

    final url = Uri.parse(
      "http://127.0.0.1:5023/api/Booking/worker/${widget.workerId}",
    );

    try {

      final response =
          await http.get(url);

      if (response.statusCode == 200) {

        setState(() {

          bookings =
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

  Color getStatusColor(
      String status) {

    switch (status) {

      case "Accepted":
        return Colors.green;

      case "Rejected":
        return Colors.red;

      case "Completed":
        return Colors.blue;

      case "Pending":
        return Colors.orange;

      default:
        return Colors.grey;
    }
  }

  Widget statCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {

    return Expanded(
      child: Container(
        padding:
            const EdgeInsets.all(24),

        decoration: BoxDecoration(
          color: Colors.white,

          borderRadius:
              BorderRadius.circular(20),

          boxShadow: [
            BoxShadow(
              color:
                  Colors.black.withOpacity(
                      0.05),

              blurRadius: 10,
            )
          ],
        ),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            Icon(
              icon,
              color: color,
              size: 34,
            ),

            const SizedBox(height: 15),

            Text(
              value,

              style: const TextStyle(
                fontSize: 30,

                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            Text(
              title,

              style: const TextStyle(
                color: Colors.grey,
              ),
            )
          ],
        ),
      ),
    );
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

              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  
                  Container(
                    width: double.infinity,

                    padding:
                        const EdgeInsets.symmetric(
                      horizontal: 60,
                      vertical: 60,
                    ),

                    decoration:
                        const BoxDecoration(
                      gradient:
                          LinearGradient(
                        colors: [
                          Color(
                              0xFF2563EB),
                          Color(
                              0xFF1E3A8A),
                        ],

                        begin:
                            Alignment.topLeft,

                        end: Alignment
                            .bottomRight,
                      ),
                    ),

                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment
                              .start,

                      children: [

                        const Text(
                          "Worker Dashboard",

                          style: TextStyle(
                            fontSize: 40,

                            fontWeight:
                                FontWeight
                                    .bold,

                            color:
                                Colors.white,
                          ),
                        ),

                        const SizedBox(
                            height: 10),

                        Text(
                          widget.email,

                          style:
                              const TextStyle(
                            color:
                                Colors.white70,

                            fontSize: 18,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 40),

                  
                  Padding(
                    padding:
                        const EdgeInsets.symmetric(
                      horizontal: 60,
                    ),

                    child: Container(
                      padding:
                          const EdgeInsets.all(
                              24),

                      decoration:
                          BoxDecoration(
                        color: Colors.white,

                        borderRadius:
                            BorderRadius
                                .circular(
                                    20),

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

                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment
                                .start,

                        children: [

                          const Text(
                            "Uredi profil",

                            style: TextStyle(
                              fontSize: 26,

                              fontWeight:
                                  FontWeight
                                      .bold,
                            ),
                          ),

                          const SizedBox(
                              height: 25),

                          Center(
                            child: CircleAvatar(
                              radius: 55,

                              backgroundColor:
                                  Colors.blue
                                      .withOpacity(
                                          0.1),

                              backgroundImage:
                                  imageController
                                          .text
                                          .isNotEmpty

                                      ? NetworkImage(
                                          imageController
                                              .text,
                                        )

                                      : null,

                              child:
                                  imageController
                                          .text
                                          .isEmpty

                                      ? const Icon(
                                          Icons
                                              .person,

                                          size: 55,

                                          color:
                                              Colors
                                                  .blue,
                                        )

                                      : null,
                            ),
                          ),

                          const SizedBox(
                              height: 25),

                          TextField(
                            controller:
                                imageController,

                            decoration:
                                InputDecoration(
                              labelText:
                                  "Profile Image URL",

                              border:
                                  OutlineInputBorder(
                                borderRadius:
                                    BorderRadius
                                        .circular(
                                            12),
                              ),
                            ),

                            onChanged: (v) {
                              setState(() {});
                            },
                          ),

                          const SizedBox(
                              height: 20),

                          TextField(
                            controller:
                                descriptionController,

                            maxLines: 3,

                            decoration:
                                InputDecoration(
                              labelText:
                                  "Opis",

                              border:
                                  OutlineInputBorder(
                                borderRadius:
                                    BorderRadius
                                        .circular(
                                            12),
                              ),
                            ),
                          ),

                          const SizedBox(
                              height: 20),

                          TextField(
                            controller:
                                locationController,

                            decoration:
                                InputDecoration(
                              labelText:
                                  "Lokacija",

                              border:
                                  OutlineInputBorder(
                                borderRadius:
                                    BorderRadius
                                        .circular(
                                            12),
                              ),
                            ),
                          ),

                          const SizedBox(
                              height: 20),

                          TextField(
                            controller:
                                phoneController,

                            decoration:
                                InputDecoration(
                              labelText:
                                  "Telefon",

                              border:
                                  OutlineInputBorder(
                                borderRadius:
                                    BorderRadius
                                        .circular(
                                            12),
                              ),
                            ),
                          ),

                          const SizedBox(
                              height: 25),

                          SizedBox(
                            width:
                                double.infinity,

                            child:
                                ElevatedButton(

                              onPressed:
                                  updateProfile,

                              style:
                                  ElevatedButton.styleFrom(
                                backgroundColor:
                                    Colors.blue,

                                padding:
                                    const EdgeInsets
                                        .symmetric(
                                  vertical: 16,
                                ),
                              ),

                              child:
                                  const Text(
                                "Sačuvaj izmjene",
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),

                  
                  Padding(
                    padding:
                        const EdgeInsets.symmetric(
                      horizontal: 60,
                    ),

                    child: Row(
                      children: [

                        statCard(
                          "Ukupno rezervacija",

                          bookings.length
                              .toString(),

                          Icons.calendar_month,

                          Colors.blue,
                        ),

                        const SizedBox(
                            width: 20),

                        statCard(
                          "Pending",

                          bookings
                              .where((b) =>
                                  b['status'] ==
                                  "Pending")
                              .length
                              .toString(),

                          Icons.access_time,

                          Colors.orange,
                        ),

                        const SizedBox(
                            width: 20),

                        statCard(
                          "Accepted",

                          bookings
                              .where((b) =>
                                  b['status'] ==
                                  "Accepted")
                              .length
                              .toString(),

                          Icons.check_circle,

                          Colors.green,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 50),

                  
                  const Padding(
                    padding:
                        EdgeInsets.symmetric(
                      horizontal: 60,
                    ),

                    child: Text(
                      "Rezervacije",

                      style: TextStyle(
                        fontSize: 28,

                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  
                  if (isLoading)

                    const Center(
                      child:
                          CircularProgressIndicator(),
                    )

                  else if (bookings.isEmpty)

                    const Padding(
                      padding:
                          EdgeInsets.all(40),

                      child: Center(
                        child: Text(
                          "Nema rezervacija",
                        ),
                      ),
                    )

                  else

                    Padding(
                      padding:
                          const EdgeInsets.symmetric(
                        horizontal: 60,
                      ),

                      child: Column(
                        children:
                            bookings.map((b) {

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
                                          20),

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

                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment
                                      .start,

                              children: [

                                Row(
                                  children: [

                                    const Icon(
                                      Icons.person,

                                      color:
                                          Colors.blue,
                                    ),

                                    const SizedBox(
                                        width: 10),

                                    Text(
                                      b['clientName']
                                          .toString(),

                                      style:
                                          const TextStyle(
                                        fontSize:
                                            20,

                                        fontWeight:
                                            FontWeight
                                                .bold,
                                      ),
                                    ),

                                    const Spacer(),

                                    Container(
                                      padding:
                                          const EdgeInsets
                                              .symmetric(
                                        horizontal:
                                            14,

                                        vertical: 8,
                                      ),

                                      decoration:
                                          BoxDecoration(
                                        color: getStatusColor(
                                                b['status'])
                                            .withOpacity(
                                                0.15),

                                        borderRadius:
                                            BorderRadius
                                                .circular(
                                                    12),
                                      ),

                                      child: Text(
                                        b['status']
                                            .toString(),

                                        style:
                                            TextStyle(
                                          color:
                                              getStatusColor(
                                                  b['status']),

                                          fontWeight:
                                              FontWeight
                                                  .bold,
                                        ),
                                      ),
                                    )
                                  ],
                                ),

                                const SizedBox(
                                    height: 18),

                                Text(
                                  "📞 ${b['clientPhone']}",
                                ),

                                const SizedBox(
                                    height: 10),

                                Text(
                                  "🔧 ${b['serviceType']}",
                                ),

                                const SizedBox(
                                    height: 10),

                                Text(
                                  "📍 ${b['address']}",
                                ),

                                const SizedBox(
                                    height: 15),

                                Text(
                                  b['description']
                                      .toString(),
                                ),

                                const SizedBox(
                                    height: 20),

                                Row(
                                  children: [

                                    Expanded(
                                      child:
                                          ElevatedButton(

                                        onPressed:
                                            () async {

                                          final url =
                                              Uri.parse(
                                            "http://127.0.0.1:5023/api/Booking/accept/${b['id']}",
                                          );

                                          await http.put(
                                              url);

                                          fetchBookings();
                                        },

                                        style:
                                            ElevatedButton.styleFrom(
                                          backgroundColor:
                                              Colors.green,
                                        ),

                                        child:
                                            const Text(
                                          "Prihvati",
                                        ),
                                      ),
                                    ),

                                    const SizedBox(
                                        width: 15),

                                    Expanded(
                                      child:
                                          ElevatedButton(

                                        onPressed:
                                            () async {

                                          final url =
                                              Uri.parse(
                                            "http://127.0.0.1:5023/api/Booking/reject/${b['id']}",
                                          );

                                          await http.put(
                                              url);

                                          fetchBookings();
                                        },

                                        style:
                                            ElevatedButton.styleFrom(
                                          backgroundColor:
                                              Colors.red,
                                        ),

                                        child:
                                            const Text(
                                          "Odbij",
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(
                                    height: 15),

                                SizedBox(
                                  width:
                                      double.infinity,

                                  child:
                                      ElevatedButton(

                                    onPressed:
                                        () async {

                                      final url =
                                          Uri.parse(
                                        "http://127.0.0.1:5023/api/Booking/complete/${b['id']}",
                                      );

                                      await http.put(
                                          url);

                                      fetchBookings();
                                    },

                                    style:
                                        ElevatedButton.styleFrom(
                                      backgroundColor:
                                          Colors.blue,
                                    ),

                                    child:
                                        const Text(
                                      "Završi posao",
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    ),

                  const SizedBox(height: 60),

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