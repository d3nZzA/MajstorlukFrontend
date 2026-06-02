import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class WorkerDetailsScreen extends StatefulWidget {

  final Map worker;

  const WorkerDetailsScreen({
    super.key,
    required this.worker,
  });

  @override
  State<WorkerDetailsScreen> createState() =>
      _WorkerDetailsScreenState();
}

class _WorkerDetailsScreenState
    extends State<WorkerDetailsScreen> {

  final addressController =
      TextEditingController();

  final descriptionController =
      TextEditingController();

  final serviceController =
      TextEditingController();

  
  final ratingController =
      TextEditingController();

  final commentController =
      TextEditingController();

  List reviews = [];

  bool loadingReviews = true;

  @override
  void initState() {
    super.initState();

    fetchReviews();
  }

  Future<void> fetchReviews() async {

    final url = Uri.parse(
      "http://127.0.0.1:5023/api/Review/worker/${widget.worker['id']}",
    );

    try {

      final response =
          await http.get(url);

      if (response.statusCode == 200) {

        setState(() {

          reviews =
              jsonDecode(response.body);

          loadingReviews = false;
        });
      }

    } catch (e) {

      print(e);
    }
  }

  
  Future<void> addReview() async {

    final url = Uri.parse(
      "http://127.0.0.1:5023/api/Review/add",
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

          "userId": 1,

          "workerProfileId":
              widget.worker['id'],

          "rating":
              int.parse(
                ratingController.text,
              ),

          "comment":
              commentController.text
        }),
      );

      if (response.statusCode == 200) {

        ratingController.clear();

        commentController.clear();

        fetchReviews();

        ScaffoldMessenger.of(context)
            .showSnackBar(

          const SnackBar(
            content: Text(
              "Recenzija dodana",
            ),
          ),
        );

      } else {

        ScaffoldMessenger.of(context)
            .showSnackBar(

          const SnackBar(
            content: Text(
              "Greška pri dodavanju recenzije",
            ),
          ),
        );
      }

    } catch (e) {

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(
          content: Text(
            "Greška konekcije",
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:
          const Color(0xFFF8FAFC),

      appBar: AppBar(
        elevation: 0,

        backgroundColor:
            const Color(0xFF0F172A),

        title: Text(
          widget.worker['fullName']
              ?? "Nepoznato",

          style: const TextStyle(
            color: Colors.white,
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding:
              const EdgeInsets.all(24),

          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,

            children: [

              
              Container(
                width: double.infinity,

                padding:
                    const EdgeInsets.all(
                        30),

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
                          28),
                ),

                child: Column(
                  children: [

                    CircleAvatar(
                      radius: 55,

                      backgroundColor:
                          Colors.white
                              .withOpacity(
                                  0.15),

                      child: const Icon(
                        Icons.person,

                        size: 55,

                        color:
                            Colors.white,
                      ),
                    ),

                    const SizedBox(
                        height: 20),

                    Text(
                      widget.worker[
                              'fullName'] ??
                          "",

                      style:
                          const TextStyle(
                        fontSize: 28,

                        fontWeight:
                            FontWeight.bold,

                        color:
                            Colors.white,
                      ),
                    ),

                    const SizedBox(
                        height: 10),

                    Text(
                      widget.worker[
                              'profession'] ??
                          "",

                      style:
                          const TextStyle(
                        color:
                            Colors.orange,

                        fontSize: 17,

                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    const SizedBox(
                        height: 20),

                    Wrap(
                      spacing: 15,
                      runSpacing: 15,

                      children: [

                        infoCard(
                          "📍 Lokacija",
                          widget.worker[
                                  'location'] ??
                              "",
                        ),

                        infoCard(
                          "📞 Telefon",
                          widget.worker[
                                  'phoneNumber'] ??
                              "",
                        ),

                        infoCard(
                          "⭐ Ocjena",
                          widget.worker[
                                  'rating']
                              .toString(),
                        ),
                      ],
                    ),

                    const SizedBox(
                        height: 25),

                    Text(
                      widget.worker[
                              'description'] ??
                          "",

                      textAlign:
                          TextAlign.center,

                      style:
                          const TextStyle(
                        color:
                            Colors.white70,

                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              
              const Text(
                "Recenzije",

                style: TextStyle(
                  fontSize: 26,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              if (loadingReviews)
                const Center(
                  child:
                      CircularProgressIndicator(),
                )
              else if (reviews.isEmpty)
                const Text(
                  "Nema recenzija",
                )
              else
                ListView.builder(
                  shrinkWrap: true,

                  physics:
                      const NeverScrollableScrollPhysics(),

                  itemCount: reviews.length,

                  itemBuilder: (context, index) {

                    final review =
                        reviews[index];

                    return Container(
                      margin:
                          const EdgeInsets.only(
                        bottom: 15,
                      ),

                      padding:
                          const EdgeInsets.all(
                              18),

                      decoration:
                          BoxDecoration(
                        color: Colors.white,

                        borderRadius:
                            BorderRadius
                                .circular(20),

                        boxShadow: [
                          BoxShadow(
                            color: Colors.black
                                .withOpacity(
                                    0.05),

                            blurRadius: 12,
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
                                Icons.star,
                                color:
                                    Colors.amber,
                              ),

                              const SizedBox(
                                  width: 5),

                              Text(
                                review['rating']
                                    .toString(),
                              ),

                              const Spacer(),

                              Text(
                                review[
                                        'userName']
                                    .toString(),

                                style:
                                    const TextStyle(
                                  fontWeight:
                                      FontWeight
                                          .bold,
                                ),
                              )
                            ],
                          ),

                          const SizedBox(
                              height: 10),

                          Text(
                            review['comment']
                                .toString(),
                          )
                        ],
                      ),
                    );
                  },
                ),

              const SizedBox(height: 40),

              
              const Text(
                "Dodaj recenziju",

                style: TextStyle(
                  fontSize: 26,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              TextField(
                controller:
                    ratingController,

                keyboardType:
                    TextInputType.number,

                decoration:
                    InputDecoration(
                  labelText:
                      "Ocjena (1-5)",

                  border:
                      OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(
                            14),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              TextField(
                controller:
                    commentController,

                maxLines: 4,

                decoration:
                    InputDecoration(
                  labelText:
                      "Komentar",

                  border:
                      OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(
                            14),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,

                child: ElevatedButton(
                  onPressed: addReview,

                  style:
                      ElevatedButton.styleFrom(
                    backgroundColor:
                        Colors.orange,

                    padding:
                        const EdgeInsets.symmetric(
                      vertical: 16,
                    ),

                    shape:
                        RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(
                              14),
                    ),
                  ),

                  child: const Text(
                    "Pošalji recenziju",

                    style: TextStyle(
                      color:
                          Colors.white,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 50),

              
              SizedBox(
                width: double.infinity,

                child: ElevatedButton(

                  onPressed: () async {

                    final url = Uri.parse(
                      "http://127.0.0.1:5023/api/Booking/create",
                    );

                    final response =
                        await showDialog(

                      context: context,

                      builder: (context) {

                        return AlertDialog(

                          shape:
                              RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(
                                    24),
                          ),

                          title: const Text(
                            "Rezervacija termina",
                          ),

                          content: SizedBox(
                            width: 400,

                            child: Column(
                              mainAxisSize:
                                  MainAxisSize.min,

                              children: [

                                TextField(
                                  controller:
                                      serviceController,

                                  decoration:
                                      const InputDecoration(
                                    labelText:
                                        "Vrsta usluge",
                                  ),
                                ),

                                const SizedBox(
                                    height: 15),

                                TextField(
                                  controller:
                                      addressController,

                                  decoration:
                                      const InputDecoration(
                                    labelText:
                                        "Adresa",
                                  ),
                                ),

                                const SizedBox(
                                    height: 15),

                                TextField(
                                  controller:
                                      descriptionController,

                                  maxLines: 4,

                                  decoration:
                                      const InputDecoration(
                                    labelText:
                                        "Opis posla",
                                  ),
                                ),
                              ],
                            ),
                          ),

                          actions: [

                            TextButton(
                              onPressed: () {
                                Navigator.pop(
                                    context);
                              },

                              child:
                                  const Text(
                                "Otkaži",
                              ),
                            ),

                            ElevatedButton(
                              onPressed: () {

                                Navigator.pop(
                                  context,
                                  true,
                                );
                              },

                              child:
                                  const Text(
                                "Pošalji",
                              ),
                            )
                          ],
                        );
                      },
                    );

                    if (response == true) {

                      try {

                        final bookingResponse =
                            await http.post(

                          url,

                          headers: {
                            "Content-Type":
                                "application/json",
                          },

                          body: jsonEncode({

                            "userId": 1,

                            "workerProfileId":
                                widget.worker['id'],

                            "date":
                                DateTime.now()
                                    .toIso8601String(),

                            "description":
                                descriptionController
                                    .text,

                            "address":
                                addressController
                                    .text,

                            "serviceType":
                                serviceController
                                    .text
                          }),
                        );

                        if (bookingResponse
                                .statusCode ==
                            200) {

                          
                          try {

                            final trackingUrl = Uri.parse(
                              "http://127.0.0.1:5023/api/Worker/booking/${widget.worker['id']}",
                            );

                            await http.post(
                                trackingUrl);

                          } catch (e) {

                            print(e);
                          }

                          ScaffoldMessenger.of(
                                  context)
                              .showSnackBar(

                            const SnackBar(
                              content: Text(
                                "Rezervacija poslana",
                              ),
                            ),
                          );

                        } else {

                          ScaffoldMessenger.of(
                                  context)
                              .showSnackBar(

                            const SnackBar(
                              content: Text(
                                "Greška pri rezervaciji",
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
                              "Greška konekcije",
                            ),
                          ),
                        );
                      }
                    }
                  },

                  style:
                      ElevatedButton.styleFrom(
                    backgroundColor:
                        Colors.orange,

                    padding:
                        const EdgeInsets.symmetric(
                      vertical: 18,
                    ),

                    shape:
                        RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(
                              16),
                    ),
                  ),

                  child: const Text(
                    "Rezerviši termin",

                    style: TextStyle(
                      color:
                          Colors.white,

                      fontWeight:
                          FontWeight.bold,

                      fontSize: 16,
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget infoCard(
      String title,
      String value) {

    return Container(
      padding:
          const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 14,
      ),

      decoration: BoxDecoration(
        color:
            Colors.white.withOpacity(
                0.08),

        borderRadius:
            BorderRadius.circular(
                18),
      ),

      child: Column(
        children: [

          Text(
            title,

            style: const TextStyle(
              color:
                  Colors.white70,

              fontSize: 13,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            value,

            style: const TextStyle(
              color: Colors.white,

              fontWeight:
                  FontWeight.bold,
            ),
          )
        ],
      ),
    );
  }
}