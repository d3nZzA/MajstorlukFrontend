import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import '../widgets/navbar.dart';
import '../widgets/footer.dart';
import 'worker_details_screen.dart';

class WorkersScreen extends StatefulWidget {

  final String? initialProfession;

  final String? initialSearch;

  const WorkersScreen({
    super.key,
    this.initialProfession,
    this.initialSearch,
  });

  @override
  State<WorkersScreen> createState() =>
      _WorkersScreenState();
}

class _WorkersScreenState
    extends State<WorkersScreen> {

  List workers = [];

  bool isLoading = true;

  final searchController =
      TextEditingController();

  final professionController =
      TextEditingController();

  final locationController =
      TextEditingController();

  final ratingController =
      TextEditingController();

  @override
  void initState() {
    super.initState();

    if (widget.initialProfession != null) {

      professionController.text =
          widget.initialProfession!;
    }

    if (widget.initialSearch != null) {

      searchController.text =
          widget.initialSearch!;
    }

    if (widget.initialProfession != null ||
        widget.initialSearch != null) {

      searchWorkers();

    } else {

      fetchWorkers();
    }
  }

  Future<void> fetchWorkers() async {

    final url = Uri.parse(
      "http://localhost:5023/api/Worker/all",
    );

    try {

      final response =
          await http.get(url);

      if (response.statusCode == 200) {

        setState(() {

          workers =
              jsonDecode(response.body);

          isLoading = false;
        });
      }

    } catch (e) {

      print(e);

      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> searchWorkers() async {

    setState(() {
      isLoading = true;
    });

    final name =
        searchController.text;

    final profession =
        professionController.text;

    final location =
        locationController.text;

    final rating =
        ratingController.text;

    final prefs =
        await SharedPreferences
            .getInstance();

    if (profession.isNotEmpty) {

      await prefs.setString(
        'preferredProfession',
        profession,
      );
    }

    final queryParams = {

      if (name.isNotEmpty)
        'name': name,

      if (location.isNotEmpty)
        'location': location,

      if (profession.isNotEmpty)
        'profession': profession,

      if (rating.isNotEmpty)
        'rating': rating,
    };

    final url = Uri.http(
      "localhost:5023",

      "/api/Worker/search",

      queryParams,
    );

    try {

      final response =
          await http.get(url);

      if (response.statusCode == 200) {

        setState(() {

          workers =
              jsonDecode(response.body);

          isLoading = false;
        });
      }

    } catch (e) {

      print(e);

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
              child: Column(
                children: [

                  Container(
                    width:
                        double.infinity,

                    padding:
                        const EdgeInsets
                            .symmetric(
                      horizontal: 60,
                      vertical: 80,
                    ),

                    decoration:
                        const BoxDecoration(
                      gradient:
                          LinearGradient(
                        colors: [
                          Color.fromARGB(
                              255,
                              51,
                              79,
                              109),

                          Color(
                              0xFF1E293B),
                        ],

                        begin:
                            Alignment.topLeft,

                        end: Alignment
                            .bottomRight,
                      ),
                    ),

                    child: Column(
                      children: [

                        const Text(
                          "Pronađi provjerenog majstora",

                          textAlign:
                              TextAlign.center,

                          style:
                              TextStyle(
                            fontSize: 42,

                            fontWeight:
                                FontWeight.bold,

                            color:
                                Colors.white,
                          ),
                        ),

                        const SizedBox(
                            height: 20),

                        const SizedBox(
                          width: 700,

                          child: Text(
                            "Pregledajte profile majstora, ocjene korisnika i pronađite idealnog izvođača za vaš posao.",

                            textAlign:
                                TextAlign.center,

                            style:
                                TextStyle(
                              color:
                                  Colors.white70,

                              fontSize: 18,

                              height: 1.7,
                            ),
                          ),
                        ),

                        const SizedBox(
                            height: 35),

                        Container(
                          width: 650,

                          padding:
                              const EdgeInsets
                                  .symmetric(
                            horizontal: 20,
                            vertical: 8,
                          ),

                          decoration:
                              BoxDecoration(
                            color:
                                Colors.white,

                            borderRadius:
                                BorderRadius
                                    .circular(
                                        18),
                          ),

                          child: TextField(
                            controller:
                                searchController,

                            onSubmitted:
                                (value) {

                              searchWorkers();
                            },

                            decoration:
                                InputDecoration(
                              border:
                                  InputBorder.none,

                              hintText:
                                  "Pretraži majstore...",

                              suffixIcon:
                                  IconButton(
                                onPressed:
                                    searchWorkers,

                                icon:
                                    const Icon(
                                  Icons.search,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  Container(
                    margin:
                        const EdgeInsets
                            .symmetric(
                      horizontal: 60,
                      vertical: 30,
                    ),

                    padding:
                        const EdgeInsets
                            .all(25),

                    decoration:
                        BoxDecoration(
                      color:
                          Colors.white,

                      borderRadius:
                          BorderRadius
                              .circular(
                                  22),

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

                    child: Row(
                      children: [

                        Expanded(
                          child:
                              filterInput(
                            professionController,

                            "Profesija",

                            Icons.handyman,
                          ),
                        ),

                        const SizedBox(
                            width: 20),

                        Expanded(
                          child:
                              filterInput(
                            locationController,

                            "Grad",

                            Icons.location_on,
                          ),
                        ),

                        const SizedBox(
                            width: 20),

                        Expanded(
                          child:
                              filterInput(
                            ratingController,

                            "Minimalna ocjena",

                            Icons.star,
                          ),
                        ),

                        const SizedBox(
                            width: 20),

                        ElevatedButton(
                          onPressed:
                              searchWorkers,

                          style:
                              ElevatedButton
                                  .styleFrom(
                            backgroundColor:
                                Colors.orange,

                            padding:
                                const EdgeInsets
                                    .symmetric(
                              horizontal:
                                  30,

                              vertical:
                                  22,
                            ),

                            shape:
                                RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius
                                      .circular(
                                          14),
                            ),
                          ),

                          child:
                              const Text(
                            "Filtriraj",

                            style:
                                TextStyle(
                              color:
                                  Colors.white,

                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),
                        )
                      ],
                    ),
                  ),

                  if (isLoading)
                    const Center(
                      child: Padding(
                        padding:
                            EdgeInsets.all(
                                40),

                        child:
                            CircularProgressIndicator(),
                      ),
                    )
                  else
                    Padding(
                      padding:
                          const EdgeInsets
                              .symmetric(
                        horizontal: 60,
                        vertical: 20,
                      ),

                      child:
                          GridView.builder(
                        shrinkWrap: true,

                        physics:
                            const NeverScrollableScrollPhysics(),

                        itemCount:
                            workers.length,

                        gridDelegate:
                            SliverGridDelegateWithFixedCrossAxisCount(

                          crossAxisCount:
                              MediaQuery.of(
                                              context)
                                          .size
                                          .width >
                                      1400
                                  ? 4
                                  : MediaQuery.of(
                                                  context)
                                              .size
                                              .width >
                                          1000
                                      ? 3
                                      : MediaQuery.of(
                                                      context)
                                                  .size
                                                  .width >
                                              700
                                          ? 2
                                          : 1,

                          crossAxisSpacing:
                              25,

                          mainAxisSpacing:
                              25,

                          childAspectRatio:
                              0.72,
                        ),

                        itemBuilder:
                            (context,
                                index) {

                          final worker =
                              workers[index];

                          return Container(
                            decoration:
                                BoxDecoration(
                              color:
                                  Colors.white,

                              borderRadius:
                                  BorderRadius
                                      .circular(
                                          24),

                              boxShadow: [
                                BoxShadow(
                                  color: Colors
                                      .black
                                      .withOpacity(
                                          0.05),

                                  blurRadius:
                                      18,

                                  offset:
                                      const Offset(
                                          0,
                                          8),
                                ),
                              ],
                            ),

                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment
                                      .start,

                              children: [

                                Container(
                                  height: 220,

                                  width:
                                      double.infinity,

                                  decoration:
                                      BoxDecoration(
                                    borderRadius:
                                        const BorderRadius
                                            .vertical(
                                      top: Radius
                                          .circular(
                                              24),
                                    ),

                                    color: Colors
                                        .grey
                                        .shade200,
                                  ),

                                  child:
                                      worker["profileImageUrl"] != null &&
                                              worker["profileImageUrl"]
                                                  .toString()
                                                  .isNotEmpty

                                          ? ClipRRect(
                                              borderRadius:
                                                  const BorderRadius.vertical(
                                                top: Radius.circular(
                                                    24),
                                              ),

                                              child: Image.network(
                                                worker[
                                                    "profileImageUrl"],

                                                fit:
                                                    BoxFit.cover,

                                                errorBuilder:
                                                    (context,
                                                        error,
                                                        stackTrace) {

                                                  return const Center(
                                                    child:
                                                        Icon(
                                                      Icons
                                                          .person,

                                                      size:
                                                          80,

                                                      color:
                                                          Colors.grey,
                                                    ),
                                                  );
                                                },
                                              ),
                                            )

                                          : const Center(
                                              child:
                                                  Icon(
                                                Icons
                                                    .person,

                                                size:
                                                    80,

                                                color:
                                                    Colors.grey,
                                              ),
                                            ),
                                ),

                                Padding(
                                  padding:
                                      const EdgeInsets
                                          .all(22),

                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment
                                            .start,

                                    children: [

                                      Text(
                                        worker[
                                                "fullName"]
                                            .toString(),

                                        style:
                                            const TextStyle(
                                          fontSize:
                                              22,

                                          fontWeight:
                                              FontWeight
                                                  .bold,

                                          color:
                                              Color(
                                                  0xFF0D1B2A),
                                        ),
                                      ),

                                      const SizedBox(
                                          height: 8),

                                      Text(
                                        worker[
                                                "profession"]
                                            .toString(),

                                        style:
                                            const TextStyle(
                                          color:
                                              Colors.orange,

                                          fontWeight:
                                              FontWeight
                                                  .w600,
                                        ),
                                      ),

                                      const SizedBox(
                                          height: 15),

                                      Row(
                                        children: [

                                          const Icon(
                                            Icons.star,

                                            color:
                                                Colors
                                                    .amber,

                                            size: 18,
                                          ),

                                          const SizedBox(
                                              width:
                                                  5),

                                          Text(
                                            worker[
                                                    "rating"]
                                                .toString(),
                                          ),

                                          const Spacer(),

                                          Text(
                                            "${worker["completedJobs"]} poslova",

                                            style:
                                                const TextStyle(
                                              color:
                                                  Colors.grey,
                                            ),
                                          ),
                                        ],
                                      ),

                                      const SizedBox(
                                          height:
                                              12),

                                      Row(
                                        children: [

                                          const Icon(
                                            Icons
                                                .location_on,

                                            size:
                                                18,

                                            color:
                                                Colors.grey,
                                          ),

                                          const SizedBox(
                                              width:
                                                  5),

                                          Expanded(
                                            child:
                                                Text(
                                              worker[
                                                      "location"]
                                                  .toString(),

                                              overflow:
                                                  TextOverflow
                                                      .ellipsis,

                                              style:
                                                  const TextStyle(
                                                color:
                                                    Colors.grey,
                                              ),
                                            ),
                                          )
                                        ],
                                      ),

                                      const SizedBox(
                                          height:
                                              25),

                                      SizedBox(
                                        width:
                                            double
                                                .infinity,

                                        child:
                                            ElevatedButton(
                                          onPressed:
                                              () async {

                                            final prefs =
                                                await SharedPreferences
                                                    .getInstance();

                                            await prefs.setString(
                                              'preferredProfession',

                                              worker["profession"]
                                                  .toString(),
                                            );

                                            Navigator
                                                .push(
                                              context,

                                              MaterialPageRoute(
                                                builder:
                                                    (_) =>
                                                        WorkerDetailsScreen(
                                                  worker:
                                                      worker,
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
                                              vertical:
                                                  18,
                                            ),

                                            shape:
                                                RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(
                                                      14),
                                            ),
                                          ),

                                          child:
                                              const Text(
                                            "Pogledaj profil",

                                            style:
                                                TextStyle(
                                              color:
                                                  Colors.white,

                                              fontWeight:
                                                  FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                )
                              ],
                            ),
                          );
                        },
                      ),
                    ),

                  const SizedBox(
                      height: 60),

                  const Footer(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget filterInput(
    TextEditingController controller,
    String hint,
    IconData icon,
  ) {

    return Container(
      padding:
          const EdgeInsets.symmetric(
        horizontal: 18,
      ),

      decoration: BoxDecoration(
        color:
            const Color(0xFFF8FAFC),

        borderRadius:
            BorderRadius.circular(14),

        border: Border.all(
          color:
              const Color(0xFFE2E8F0),
        ),
      ),

      child: TextField(
        controller: controller,

        onSubmitted: (value) {
          searchWorkers();
        },

        decoration: InputDecoration(
          border: InputBorder.none,

          hintText: hint,

          icon: Icon(
            icon,
            color: Colors.orange,
          ),
        ),
      ),
    );
  }
}