import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../screens/worker_details_screen.dart';

class WorkersSection extends StatelessWidget {

  final List workers;

  const WorkersSection({
    super.key,
    required this.workers,
  });

  
  Future<void> trackProfileClick(
      int workerId) async {

    try {

      final url = Uri.parse(
        "http://localhost:5023/api/Worker/profile-click/$workerId",
      );

      await http.post(url);

    } catch (e) {

      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {

    return Container(
      width: double.infinity,

      margin:
          const EdgeInsets.symmetric(
        horizontal: 40,
      ),

      padding:
          const EdgeInsets.all(35),

      decoration: BoxDecoration(
        gradient:
            const LinearGradient(
          colors: [
            Color(0xFF0F172A),
            Color(0xFF132238),
          ],
        ),

        borderRadius:
            BorderRadius.circular(
                30),

        boxShadow: [
          BoxShadow(
            color: Colors.black
                .withOpacity(0.08),

            blurRadius: 20,
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [

          const Text(
            "Najbolje ocijenjeni majstori",

            style: TextStyle(
              fontSize: 34,

              fontWeight:
                  FontWeight.bold,

              color: Colors.white,
            ),
          ),

          const SizedBox(height: 12),

          const Text(
            "Provjereni i najbolje ocijenjeni majstori na platformi.",

            style: TextStyle(
              color: Colors.white70,

              fontSize: 16,
            ),
          ),

          const SizedBox(height: 35),

          GridView.builder(
            shrinkWrap: true,

            physics:
                const NeverScrollableScrollPhysics(),

            itemCount:
                workers.length,

            gridDelegate:
                SliverGridDelegateWithFixedCrossAxisCount(

              crossAxisCount:
                  MediaQuery.of(context)
                              .size
                              .width >
                          1400
                      ? 4
                      : MediaQuery.of(context)
                                  .size
                                  .width >
                              1000
                          ? 3
                          : MediaQuery.of(context)
                                      .size
                                      .width >
                                  700
                              ? 2
                              : 1,

              crossAxisSpacing:
                  20,

              mainAxisSpacing:
                  20,

              childAspectRatio:
                  MediaQuery.of(context)
                              .size
                              .width >
                          1400
                      ? 1.08
                      : MediaQuery.of(context)
                                  .size
                                  .width >
                              1100
                          ? 0.98
                          : MediaQuery.of(context)
                                      .size
                                      .width >
                                  700
                              ? 0.82
                              : 0.68,
            ),

            itemBuilder:
                (context, index) {

              final w =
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
                ),

                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,

                  children: [

                    
                    Container(
                      height: 115,

                      decoration:
                          const BoxDecoration(
                        color: Color(
                            0xFFE5E7EB),

                        borderRadius:
                            BorderRadius
                                .vertical(
                          top:
                              Radius.circular(
                                  24),
                        ),
                      ),

                      child:
                          const Center(
                        child: Icon(
                          Icons.person,

                          size: 45,

                          color:
                              Colors.white,
                        ),
                      ),
                    ),

                    Expanded(
                      child: Padding(
                        padding:
                            const EdgeInsets
                                .all(12),

                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment
                                  .start,

                          children: [

                            Text(
                              w['fullName'],

                              maxLines: 2,

                              overflow:
                                  TextOverflow
                                      .ellipsis,

                              style:
                                  const TextStyle(
                                fontWeight:
                                    FontWeight
                                        .bold,

                                fontSize:
                                    16,

                                color:
                                    Color(
                                        0xFF0F172A),
                              ),
                            ),

                            const SizedBox(
                                height: 6),

                            Text(
                              w['profession'],

                              maxLines: 1,

                              overflow:
                                  TextOverflow
                                      .ellipsis,

                              style:
                                  const TextStyle(
                                color:
                                    Colors.orange,

                                fontWeight:
                                    FontWeight
                                        .bold,

                                fontSize:
                                    13,
                              ),
                            ),

                            const SizedBox(
                                height: 10),

                            Row(
                              children: [

                                const Icon(
                                  Icons.star,

                                  size: 15,

                                  color:
                                      Colors.amber,
                                ),

                                const SizedBox(
                                    width:
                                        4),

                                Text(
                                  w['rating']
                                      .toString(),

                                  style:
                                      const TextStyle(
                                    fontSize:
                                        13,
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(
                                height: 8),

                            Text(
                              "📍 ${w['location']}",

                              maxLines: 1,

                              overflow:
                                  TextOverflow
                                      .ellipsis,

                              style:
                                  const TextStyle(
                                fontSize:
                                    12,

                                color:
                                    Colors.grey,
                              ),
                            ),

                            const Spacer(),

                            SizedBox(
                              width:
                                  double.infinity,

                              child:
                                  ElevatedButton(

                                onPressed: () async {

                                  
                                  await trackProfileClick(
                                    w['id'],
                                  );

                                  Navigator.push(
                                    context,

                                    MaterialPageRoute(
                                      builder: (_) =>
                                          WorkerDetailsScreen(
                                        worker:
                                            w,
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
                                        11,
                                  ),

                                  shape:
                                      RoundedRectangleBorder(
                                    borderRadius:
                                        BorderRadius.circular(
                                            12),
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

                                    fontSize:
                                        13,
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              );
            },
          )
        ],
      ),
    );
  }
}