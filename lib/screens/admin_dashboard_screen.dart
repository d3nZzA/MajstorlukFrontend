import 'package:flutter/material.dart';
import 'package:http/http.dart'
    as http;
import 'dart:convert';

import '../widgets/navbar.dart';
import '../widgets/footer.dart';

class AdminDashboardScreen
    extends StatefulWidget {

  final String email;

  const AdminDashboardScreen({
    super.key,
    required this.email,
  });

  @override
  State<AdminDashboardScreen>
      createState() =>
          _AdminDashboardScreenState();
}

class _AdminDashboardScreenState
    extends State<AdminDashboardScreen> {

  Map stats = {};

  List bookings = [];

  List workers = [];

  List users = [];

  bool isLoading = true;

  bool loadingBookings = true;

  bool loadingWorkers = true;

  bool loadingUsers = true;

  @override
  void initState() {
    super.initState();

    fetchStats();

    fetchBookings();

    fetchWorkers();

    fetchUsers();
  }

  Future<void> fetchStats() async {

    final url = Uri.parse(
      "http://127.0.0.1:5023/api/Admin/stats",
    );

    try {

      final response =
          await http.get(url);

      if (response.statusCode ==
          200) {

        setState(() {

          stats =
              jsonDecode(
                  response.body);

          isLoading = false;
        });
      }

    } catch (e) {

      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> fetchBookings() async {

    final url = Uri.parse(
      "http://127.0.0.1:5023/api/Booking/admin/all",
    );

    try {

      final response =
          await http.get(url);

      if (response.statusCode ==
          200) {

        setState(() {

          bookings =
              jsonDecode(
                  response.body);

          loadingBookings =
              false;
        });
      }

    } catch (e) {

      setState(() {
        loadingBookings = false;
      });
    }
  }

  Future<void> fetchWorkers() async {

    final url = Uri.parse(
      "http://127.0.0.1:5023/api/Worker/all",
    );

    try {

      final response =
          await http.get(url);

      if (response.statusCode ==
          200) {

        setState(() {

          workers =
              jsonDecode(
                  response.body);

          loadingWorkers =
              false;
        });
      }

    } catch (e) {

      setState(() {
        loadingWorkers = false;
      });
    }
  }

  Future<void> fetchUsers() async {

    final url = Uri.parse(
      "http://127.0.0.1:5023/api/Auth/users",
    );

    try {

      final response =
          await http.get(url);

      if (response.statusCode ==
          200) {

        setState(() {

          users =
              jsonDecode(
                  response.body);

          loadingUsers =
              false;
        });
      }

    } catch (e) {

      setState(() {
        loadingUsers = false;
      });
    }
  }

  
  Future<void> deleteWorker(
      int id) async {

    final url = Uri.parse(
      "http://127.0.0.1:5023/api/Worker/$id",
    );

    try {

      final response =
          await http.delete(url);

      if (response.statusCode ==
          200) {

        fetchWorkers();

        ScaffoldMessenger.of(
                context)
            .showSnackBar(

          const SnackBar(
            content: Text(
              "Majstor obrisan",
            ),
          ),
        );
      }

    } catch (e) {

      ScaffoldMessenger.of(
              context)
          .showSnackBar(

        const SnackBar(
          content: Text(
            "Greška pri brisanju",
          ),
        ),
      );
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
            const EdgeInsets.all(
                24),

        decoration: BoxDecoration(
          color: Colors.white,

          borderRadius:
              BorderRadius.circular(
                  20),

          boxShadow: [
            BoxShadow(
              color: Colors.black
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

            Icon(
              icon,
              color: color,
              size: 34,
            ),

            const SizedBox(
                height: 15),

            Text(
              value,

              style:
                  const TextStyle(
                fontSize: 30,

                fontWeight:
                    FontWeight
                        .bold,
              ),
            ),

            const SizedBox(
                height: 6),

            Text(
              title,

              style:
                  const TextStyle(
                color: Colors.grey,
              ),
            )
          ],
        ),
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
                crossAxisAlignment:
                    CrossAxisAlignment
                        .start,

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
                              0xFF7C3AED),
                          Color(
                              0xFF4C1D95),
                        ],

                        begin:
                            Alignment
                                .topLeft,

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
                          "Admin Dashboard",

                          style:
                              TextStyle(
                            fontSize: 40,

                            fontWeight:
                                FontWeight
                                    .bold,

                            color: Colors
                                .white,
                          ),
                        ),

                        const SizedBox(
                            height: 10),

                        Text(
                          widget.email,

                          style:
                              const TextStyle(
                            color: Colors
                                .white70,

                            fontSize: 18,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(
                      height: 40),

                  if (isLoading)

                    const Center(
                      child:
                          CircularProgressIndicator(),
                    )

                  else

                    Padding(
                      padding:
                          const EdgeInsets
                              .symmetric(
                        horizontal: 60,
                      ),

                      child: Row(
                        children: [

                          statCard(
                            "Korisnici",

                            stats['users']
                                .toString(),

                            Icons.people,

                            Colors.blue,
                          ),

                          const SizedBox(
                              width: 20),

                          statCard(
                            "Majstori",

                            stats['workers']
                                .toString(),

                            Icons.handyman,

                            Colors.orange,
                          ),

                          const SizedBox(
                              width: 20),

                          statCard(
                            "Rezervacije",

                            stats['bookings']
                                .toString(),

                            Icons
                                .calendar_month,

                            Colors.green,
                          ),

                          const SizedBox(
                              width: 20),

                          statCard(
                            "Recenzije",

                            stats['reviews']
                                .toString(),

                            Icons.star,

                            Colors.purple,
                          ),
                        ],
                      ),
                    ),

                  const SizedBox(
                      height: 60),

                  
                  const Padding(
                    padding:
                        EdgeInsets
                            .symmetric(
                      horizontal: 60,
                    ),

                    child: Text(
                      "Svi majstori",

                      style: TextStyle(
                        fontSize: 28,
                        fontWeight:
                            FontWeight
                                .bold,
                      ),
                    ),
                  ),

                  const SizedBox(
                      height: 25),

                  if (loadingWorkers)

                    const Center(
                      child:
                          CircularProgressIndicator(),
                    )

                  else

                    Padding(
                      padding:
                          const EdgeInsets
                              .symmetric(
                        horizontal: 60,
                      ),

                      child: Container(
                        width:
                            double.infinity,

                        padding:
                            const EdgeInsets
                                .all(20),

                        decoration:
                            BoxDecoration(
                          color:
                              Colors.white,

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

                              blurRadius:
                                  10,
                            )
                          ],
                        ),

                        child:
                            SingleChildScrollView(
                          scrollDirection:
                              Axis.horizontal,

                          child:
                              DataTable(

                            columns: const [

                              DataColumn(
                                label:
                                    Text("Ime"),
                              ),

                              DataColumn(
                                label: Text(
                                    "Profesija"),
                              ),

                              DataColumn(
                                label:
                                    Text("Grad"),
                              ),

                              DataColumn(
                                label:
                                    Text("Ocjena"),
                              ),

                              DataColumn(
                                label:
                                    Text("Akcije"),
                              ),
                            ],

                            rows: workers
                                .map(
                              (worker) {

                                return DataRow(
                                  cells: [

                                    DataCell(
                                      Text(worker[
                                          'fullName']),
                                    ),

                                    DataCell(
                                      Text(worker[
                                          'profession']),
                                    ),

                                    DataCell(
                                      Text(worker[
                                          'location']),
                                    ),

                                    DataCell(
                                      Text(worker[
                                              'rating']
                                          .toString()),
                                    ),

                                    DataCell(

                                      IconButton(

                                        onPressed:
                                            () {

                                          deleteWorker(
                                            worker['id'],
                                          );
                                        },

                                        icon:
                                            const Icon(
                                          Icons
                                              .delete,

                                          color:
                                              Colors
                                                  .red,
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ).toList(),
                          ),
                        ),
                      ),
                    ),

                  const SizedBox(
                      height: 60),

                  
                  const Padding(
                    padding:
                        EdgeInsets
                            .symmetric(
                      horizontal: 60,
                    ),

                    child: Text(
                      "Svi korisnici",

                      style: TextStyle(
                        fontSize: 28,
                        fontWeight:
                            FontWeight
                                .bold,
                      ),
                    ),
                  ),

                  const SizedBox(
                      height: 25),

                  if (loadingUsers)

                    const Center(
                      child:
                          CircularProgressIndicator(),
                    )

                  else

                    Padding(
                      padding:
                          const EdgeInsets
                              .symmetric(
                        horizontal: 60,
                      ),

                      child: Container(
                        width:
                            double.infinity,

                        padding:
                            const EdgeInsets
                                .all(20),

                        decoration:
                            BoxDecoration(
                          color:
                              Colors.white,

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

                              blurRadius:
                                  10,
                            )
                          ],
                        ),

                        child:
                            SingleChildScrollView(
                          scrollDirection:
                              Axis.horizontal,

                          child:
                              DataTable(

                            columns: const [

                              DataColumn(
                                label:
                                    Text("Ime"),
                              ),

                              DataColumn(
                                label:
                                    Text("Email"),
                              ),

                              DataColumn(
                                label:
                                    Text("Role"),
                              ),

                              DataColumn(
                                label:
                                    Text("Telefon"),
                              ),
                            ],

                            rows: users
                                .map(
                              (user) {

                                return DataRow(
                                  cells: [

                                    DataCell(
                                      Text(user[
                                          'fullName']),
                                    ),

                                    DataCell(
                                      Text(user[
                                          'email']),
                                    ),

                                    DataCell(
                                      Text(user[
                                          'role']),
                                    ),

                                    DataCell(
                                      Text(
                                        user[
                                                'phoneNumber'] ??
                                            "",
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ).toList(),
                          ),
                        ),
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