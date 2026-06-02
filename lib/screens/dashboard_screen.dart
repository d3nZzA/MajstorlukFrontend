import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import '../widgets/navbar.dart';
import '../widgets/hero_section.dart';
import '../widgets/services_section.dart';
import '../widgets/workers_section.dart';
import '../widgets/footer.dart';
import '../widgets/ai_chatbot.dart';

import 'worker_details_screen.dart';

class DashboardScreen extends StatefulWidget {

  final String email;

  const DashboardScreen({
    super.key,
    required this.email,
  });

  @override
  State<DashboardScreen> createState() =>
      _DashboardScreenState();
}

class _DashboardScreenState
    extends State<DashboardScreen> {

  List workers = [];

  List filteredWorkers = [];

  List recommendedWorkers = [];

  List trendingWorkers = [];

  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    fetchWorkers();

    fetchTrendingWorkers();
  }

  void fetchWorkers() async {

    final url = Uri.parse(
      "http://localhost:5023/api/Review/top-rated",
    );

    try {

      final response =
          await http.get(url);

      final data =
          jsonDecode(response.body);

      setState(() {

        workers = List.from(data);

        filteredWorkers =
            List.from(data);

        isLoading = false;
      });

      loadRecommendations();

    } catch (e) {

      setState(() {
        isLoading = false;
      });
    }
  }

  
  Future<void> fetchTrendingWorkers() async {

    try {

      final url = Uri.parse(
        "http://localhost:5023/api/Worker/trending",
      );

      final response =
          await http.get(url);

      if (response.statusCode == 200) {

        final data =
            jsonDecode(response.body);

        setState(() {

          trendingWorkers =
              List.from(data);
        });
      }

    } catch (e) {

      print(e);
    }
  }

  
  Future<void> loadRecommendations() async {

    final prefs =
        await SharedPreferences
            .getInstance();

    final preferredProfession =
        prefs.getString(
            'preferredProfession');

    if (preferredProfession ==
            null ||
        preferredProfession
            .isEmpty) {
      return;
    }

    final recommended =
        workers.where((worker) {

      return worker["profession"]
              .toString()
              .toLowerCase() ==
          preferredProfession
              .toLowerCase();
    }).toList();

    recommended.sort((a, b) {

      final aScore =
          (a["rating"] ?? 0) +
              (a["completedJobs"] ??
                      0) *
                  0.1;

      final bScore =
          (b["rating"] ?? 0) +
              (b["completedJobs"] ??
                      0) *
                  0.1;

      return bScore.compareTo(
          aScore);
    });

    setState(() {

      recommendedWorkers =
          recommended
              .take(4)
              .toList();
    });
  }

  void search(String query) {

    final results =
        workers.where((w) {

      final name =
          (w['fullName'] ?? "")
              .toString()
              .toLowerCase();

      final location =
          (w['location'] ?? "")
              .toString()
              .toLowerCase();

      return name.contains(
                  query.toLowerCase()) ||

          location.contains(
                  query.toLowerCase());

    }).toList();

    setState(() {

      filteredWorkers = results;
    });
  }

  Widget buildTrendingCard(
      BuildContext context,
      Map worker) {

    return Container(
      width: 270,

      padding:
          const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius:
            BorderRadius.circular(
                24),

        boxShadow: [
          BoxShadow(
            color: Colors.black
                .withOpacity(0.05),

            blurRadius: 15,
          )
        ],
      ),

      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [

          Row(
            children: [

              Container(
                padding:
                    const EdgeInsets.all(
                        12),

                decoration:
                    BoxDecoration(
                  color: const Color.from(alpha: 1, red: 1, green: 0.596, blue: 0)
                      .withOpacity(0.12),

                  borderRadius:
                      BorderRadius.circular(
                          16),
                ),

                child: const Icon(
                  Icons.local_fire_department,

                  color:
                      Colors.orange,
                ),
              ),

              const Spacer(),

              Container(
                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),

                decoration:
                    BoxDecoration(
                  color: Colors.green
                      .withOpacity(0.1),

                  borderRadius:
                      BorderRadius.circular(
                          12),
                ),

                child: const Text(
                  "TRENDING",

                  style: TextStyle(
                    color:
                        Colors.green,

                    fontSize: 11,

                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
              )
            ],
          ),

          const SizedBox(height: 18),

          Text(
            worker['fullName'],

            style: const TextStyle(
              fontSize: 19,

              fontWeight:
                  FontWeight.bold,

              color:
                  Color(0xFF0F172A),
            ),
          ),

          const SizedBox(height: 8),

          Text(
            worker['profession'],

            style: const TextStyle(
              color: Colors.orange,

              fontWeight:
                  FontWeight.bold,
            ),
          ),

          const SizedBox(height: 14),

          Row(
            children: [

              const Icon(
                Icons.star,

                color:
                    Colors.amber,

                size: 18,
              ),

              const SizedBox(width: 5),

              Text(
                worker['rating']
                    .toString(),
              ),
            ],
          ),

          const SizedBox(height: 10),

          Text(
            "${worker['profileClicks']} pregleda profila",

            style: const TextStyle(
              fontSize: 13,

              color: Colors.grey,
            ),
          ),

          const SizedBox(height: 22),

          SizedBox(
            width: double.infinity,

            child: ElevatedButton(

              onPressed: () {

                Navigator.push(
                  context,

                  MaterialPageRoute(
                    builder: (_) =>
                        WorkerDetailsScreen(
                      worker: worker,
                    ),
                  ),
                );
              },

              style:
                  ElevatedButton.styleFrom(
                backgroundColor:
                    Colors.orange,

                padding:
                    const EdgeInsets.symmetric(
                  vertical: 14,
                ),

                shape:
                    RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(
                          14),
                ),
              ),

              child: const Text(
                "Pogledaj profil",

                style: TextStyle(
                  color: Colors.white,

                  fontWeight:
                      FontWeight.bold,
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:
          const Color(
              0xFFF8FAFC),

      body: Stack(
        children: [

          isLoading

              ? const Center(
                  child:
                      CircularProgressIndicator(),
                )

              : Column(
                  children: [

                    const Navbar(),

                    Expanded(
                      child:
                          SingleChildScrollView(

                        child: Column(
                          children: [

                            const HeroSection(),

                            const SizedBox(
                                height: 45),

                            const ServicesSection(),

                            const SizedBox(
                                height: 60),

                            
                            if (recommendedWorkers
                                .isNotEmpty)

                              Container(
                                width:
                                    double.infinity,

                                margin:
                                    const EdgeInsets.symmetric(
                                  horizontal:
                                      40,
                                ),

                                padding:
                                    const EdgeInsets.all(
                                        35),

                                decoration:
                                    BoxDecoration(
                                  gradient:
                                      const LinearGradient(
                                    colors: [
                                      Color(
                                          0xFF0F172A),
                                      Color(
                                          0xFF132238),
                                    ],
                                  ),

                                  borderRadius:
                                      BorderRadius.circular(
                                          30),

                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors
                                          .black
                                          .withOpacity(
                                              0.08),

                                      blurRadius:
                                          20,
                                    ),
                                  ],
                                ),

                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,

                                  children: [

                                    const Text(
                                      "Preporučujemo vam sljedeće majstore",

                                      style: TextStyle(
                                        fontSize:
                                            34,

                                        fontWeight:
                                            FontWeight.bold,

                                        color:
                                            Colors.white,
                                      ),
                                    ),

                                    const SizedBox(
                                        height:
                                            12),

                                    const Text(
                                      "Pogledajte sljedeće majstore koji vam možda odgovaraju.",

                                      style: TextStyle(
                                        color:
                                            Colors.white70,

                                        fontSize:
                                            16,
                                      ),
                                    ),

                                    const SizedBox(
                                        height:
                                            35),

                                    Wrap(
                                      spacing:
                                          20,

                                      runSpacing:
                                          20,

                                      children:
                                          recommendedWorkers.map(
                                        (worker) {

                                          return buildTrendingCard(
                                            context,
                                            worker,
                                          );
                                        },
                                      ).toList(),
                                    )
                                  ],
                                ),
                              ),

                            const SizedBox(
                                height: 60),

                            
                            if (trendingWorkers
                                .isNotEmpty)

                              Container(
                                width:
                                    double.infinity,

                                margin:
                                    const EdgeInsets.symmetric(
                                  horizontal:
                                      40,
                                ),

                                padding:
                                    const EdgeInsets.all(
                                        35),

                                decoration:
                                    BoxDecoration(
                                  color:
                                      Colors.white,

                                  borderRadius:
                                      BorderRadius.circular(
                                          30),

                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors
                                          .black
                                          .withOpacity(
                                              0.05),

                                      blurRadius:
                                          20,
                                    ),
                                  ],
                                ),

                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,

                                  children: [

                                    const Text(
                                      "Trending majstori ove sedmice",

                                      style: TextStyle(
                                        fontSize:
                                            32,

                                        fontWeight:
                                            FontWeight.bold,

                                        color:
                                            Color(
                                                0xFF0F172A),
                                      ),
                                    ),

                                    const SizedBox(
                                        height:
                                            10),

                                    const Text(
                                      "Najtraženiji i najaktivniji majstori na platformi.",

                                      style: TextStyle(
                                        color:
                                            Colors.grey,

                                        fontSize:
                                            15,
                                      ),
                                    ),

                                    const SizedBox(
                                        height:
                                            30),

                                    Wrap(
                                      spacing:
                                          20,

                                      runSpacing:
                                          20,

                                      children:
                                          trendingWorkers.map(
                                        (worker) {

                                          return buildTrendingCard(
                                            context,
                                            worker,
                                          );
                                        },
                                      ).toList(),
                                    )
                                  ],
                                ),
                              ),

                            const SizedBox(
                                height: 60),

                            
                            WorkersSection(
                              workers:
                                  filteredWorkers,
                            ),

                            const SizedBox(
                                height: 50),

                            const Footer(),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

          
          const AIChatbot(),
        ],
      ),
    );
  }
}