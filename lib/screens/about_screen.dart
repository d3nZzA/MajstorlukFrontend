import 'package:flutter/material.dart';

import '../widgets/navbar.dart';
import '../widgets/footer.dart';
import 'services_screen.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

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
                            Alignment
                                .topLeft,

                        end:
                            Alignment
                                .bottomRight,
                      ),
                    ),

                    child: Column(
                      children: [

                        const Text(
                          "O platformi Majstorluk",

                          textAlign:
                              TextAlign
                                  .center,

                          style:
                              TextStyle(
                            fontSize: 42,

                            fontWeight:
                                FontWeight
                                    .bold,

                            color:
                                Colors
                                    .white,
                          ),
                        ),

                        const SizedBox(
                            height: 20),

                        const SizedBox(
                          width: 700,

                          child: Text(
                            "Povezujemo korisnike sa provjerenim majstorima širom Bosne i Hercegovine kroz pouzdanu i jednostavnu platformu.",

                            textAlign:
                                TextAlign
                                    .center,

                            style:
                                TextStyle(
                              color: Colors
                                  .white70,

                              fontSize: 18,

                              height: 1.7,
                            ),
                          ),
                        ),

                        const SizedBox(
                            height: 40),

                        
                        Wrap(
                          alignment:
                              WrapAlignment.center,

                          spacing: 18,
                          runSpacing: 18,

                          children: [

                            featureBadge(
                              Icons
                                  .verified_rounded,

                              "Pouzdano",
                            ),

                            featureBadge(
                              Icons
                                  .bolt_rounded,

                              "Brzo",
                            ),

                            featureBadge(
                              Icons
                                  .check_circle_rounded,

                              "Jednostavno",
                            ),
                          ],
                        )
                      ],
                    ),
                  ),

                  
                  Padding(
                    padding:
                        const EdgeInsets
                            .symmetric(
                      horizontal: 60,
                      vertical: 70,
                    ),

                    child: Column(
                      children: [

                        
                        Row(
                          children: [

                            Expanded(
                              child:
                                  infoCard(
                                Icons
                                    .handyman,

                                "Šta je Majstorluk?",

                                "Platforma koja omogućava korisnicima da brzo pronađu pouzdane majstore za različite vrste usluga.",
                              ),
                            ),

                            const SizedBox(
                                width: 25),

                            Expanded(
                              child:
                                  infoCard(
                                Icons
                                    .track_changes,

                                "Naš cilj",

                                "Pojednostaviti proces pronalaska kvalitetnih majstora i poboljšati komunikaciju.",
                              ),
                            ),

                            const SizedBox(
                                width: 25),

                            Expanded(
                              child:
                                  infoCard(
                                Icons
                                    .verified_user,

                                "Sigurnost",

                                "Radimo na tome da korisnici imaju pristup provjerenim i pouzdanim izvođačima usluga.",
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(
                            height: 70),

                        
                        Container(
                          padding:
                              const EdgeInsets
                                  .symmetric(
                            vertical: 40,
                            horizontal: 30,
                          ),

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
                                    20,
                              ),
                            ],
                          ),

                          child: Row(
                            mainAxisAlignment:
                                MainAxisAlignment
                                    .spaceAround,

                            children: [

                              statItem(
                                "100+",
                                "Majstora",
                              ),

                              statItem(
                                "500+",
                                "Završenih poslova",
                              ),

                              statItem(
                                "24/7",
                                "Dostupnost",
                              ),

                              statItem(
                                "4.9",
                                "Prosječna ocjena",
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(
                            height: 70),

                        
                        Container(
                          width:
                              double.infinity,

                          padding:
                              const EdgeInsets
                                  .all(50),

                          decoration:
                              BoxDecoration(
                            borderRadius:
                                BorderRadius
                                    .circular(
                                        24),

                            gradient:
                                const LinearGradient(
                              colors: [
                                Color(
                                    0xFF0D1B2A),

                                Color(
                                    0xFF1E293B),
                              ],
                            ),
                          ),

                          child: Column(
                            children: [

                              const Text(
                                "Spremni pronaći svog majstora?",

                                style:
                                    TextStyle(
                                  color:
                                      Colors
                                          .white,

                                  fontSize:
                                      30,

                                  fontWeight:
                                      FontWeight
                                          .bold,
                                ),
                              ),

                              const SizedBox(
                                  height: 15),

                              const Text(
                                "Pretražite usluge i kontaktirajte provjerene majstore već danas.",

                                style:
                                    TextStyle(
                                  color: Colors
                                      .white70,

                                  fontSize: 16,
                                ),

                                textAlign:
                                    TextAlign
                                        .center,
                              ),

                              const SizedBox(
                                  height: 30),

                              ElevatedButton(
                                onPressed:
                                    () {

                                  Navigator.push(
                                    context,

                                    MaterialPageRoute(
                                      builder:
                                          (_) =>
                                              const ServicesScreen(),
                                    ),
                                  );
                                },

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
                                  "Pregledaj usluge",

                                  style:
                                      TextStyle(
                                    color: Colors
                                        .white,

                                    fontWeight:
                                        FontWeight
                                            .bold,
                                  ),
                                ),
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  ),

                  const Footer(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  
  static Widget featureBadge(
    IconData icon,
    String text,
  ) {

    return Container(
      width: 190,
      height: 70,

      decoration: BoxDecoration(
        color:
            Colors.white.withOpacity(
                0.08),

        borderRadius:
            BorderRadius.circular(
                18),

        border: Border.all(
          color:
              Colors.white24,
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.black
                .withOpacity(0.10),

            blurRadius: 12,
          )
        ],
      ),

      child: Row(
        mainAxisAlignment:
            MainAxisAlignment.center,

        children: [

          Container(
            padding:
                const EdgeInsets.all(
                    10),

            decoration: BoxDecoration(
              color: Colors.orange
                  .withOpacity(0.15),

              shape: BoxShape.circle,
            ),

            child: Icon(
              icon,
              color: Colors.orange,
              size: 20,
            ),
          ),

          const SizedBox(width: 12),

          Text(
            text,

            style: const TextStyle(
              color: Colors.white,

              fontSize: 15,

              fontWeight:
                  FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  
  static Widget infoCard(
    IconData icon,
    String title,
    String description,
  ) {

    return Container(
      padding:
          const EdgeInsets.all(30),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius:
            BorderRadius.circular(
                22),

        boxShadow: [
          BoxShadow(
            color: Colors.black
                .withOpacity(0.05),

            blurRadius: 18,
          ),
        ],
      ),

      child: Column(
        children: [

          Container(
            padding:
                const EdgeInsets.all(
                    18),

            decoration: BoxDecoration(
              color: Colors.orange
                  .withOpacity(0.12),

              shape: BoxShape.circle,
            ),

            child: Icon(
              icon,
              color: Colors.orange,
              size: 38,
            ),
          ),

          const SizedBox(height: 20),

          Text(
            title,

            textAlign:
                TextAlign.center,

            style: const TextStyle(
              fontWeight:
                  FontWeight.bold,

              fontSize: 20,

              color:
                  Color(0xFF0D1B2A),
            ),
          ),

          const SizedBox(height: 12),

          Text(
            description,

            textAlign:
                TextAlign.center,

            style: const TextStyle(
              color: Colors.grey,

              height: 1.6,
            ),
          )
        ],
      ),
    );
  }

  
  static Widget statItem(
    String number,
    String label,
  ) {

    return Column(
      children: [

        Text(
          number,

          style: const TextStyle(
            fontSize: 34,

            fontWeight:
                FontWeight.bold,

            color: Colors.orange,
          ),
        ),

        const SizedBox(height: 8),

        Text(
          label,

          style: const TextStyle(
            color: Colors.grey,

            fontSize: 15,
          ),
        ),
      ],
    );
  }
}