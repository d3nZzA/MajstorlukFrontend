import 'package:flutter/material.dart';

import '../screens/dashboard_screen.dart';
import '../screens/services_screen.dart';
import '../screens/about_screen.dart';
import '../screens/contact_screen.dart';

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {

    return Container(
      color: const Color(0xFF0D1B2A),

      padding:
          const EdgeInsets.symmetric(
        horizontal: 60,
        vertical: 40,
      ),

      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [

          Row(
            crossAxisAlignment:
                CrossAxisAlignment.start,

            mainAxisAlignment:
                MainAxisAlignment
                    .spaceBetween,

            children: [

              
              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,

                  children: const [

                    Row(
                      children: [

                        Icon(
                          Icons.handyman,
                          color:
                              Colors.orange,
                        ),

                        SizedBox(width: 10),

                        Text(
                          "majstorluk",

                          style: TextStyle(
                            color:
                                Colors.white,

                            fontSize: 18,

                            fontWeight:
                                FontWeight
                                    .bold,
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 10),

                    Text(
                      "Povezujemo vas sa najboljim majstorima za sve vrste usluga u Bosni i Hercegovini.",

                      style: TextStyle(
                        color:
                            Colors.white70,

                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),

              
              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,

                  children: [

                    const Text(
                      "Navigacija",

                      style: TextStyle(
                        color:
                            Colors.white,

                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    const SizedBox(
                        height: 10),

                    footerLink(
                      context,
                      "Početna",

                      const DashboardScreen(
                        email: "",
                      ),
                    ),

                    footerLink(
                      context,
                      "Usluge",

                      const ServicesScreen(),
                    ),

                    footerLink(
                      context,
                      "O nama",

                      const AboutScreen(),
                    ),

                    footerLink(
                      context,
                      "Kontakt",

                      const ContactScreen(),
                    ),
                  ],
                ),
              ),

              
              footerColumn(
                "Usluge",

                [
                  "Vodoinstalacije",
                  "Elektroinstalacije",
                  "Stolarija",
                  "Molerski radovi",
                  "Grijanje i klima",
                  "Keramika"
                ],
              ),

              
              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,

                  children: const [

                    Text(
                      "Kontakt",

                      style: TextStyle(
                        color:
                            Colors.white,

                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 10),

                    Text(
                      "📞 +387 61 123 456",

                      style: TextStyle(
                        color:
                            Colors.white70,
                      ),
                    ),

                    Text(
                      "✉️ infomajstorlukba@gmail.com",

                      style: TextStyle(
                        color:
                            Colors.white70,
                      ),
                    ),

                    Text(
                      "📍 Rifata Burdževića 54, Sarajevo, BiH",

                      style: TextStyle(
                        color:
                            Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 40),

          
          const Center(
            child: Text(
              "© 2026 Majstorluk.ba - Sva prava zadržana.",

              style: TextStyle(
                color: Colors.white54,
                fontSize: 12,
              ),
            ),
          )
        ],
      ),
    );
  }

  // 
  static Widget footerLink(
    BuildContext context,
    String text,
    Widget screen,
  ) {

    return Padding(
      padding:
          const EdgeInsets.only(
              bottom: 6),

      child: InkWell(
        onTap: () {

          Navigator.push(
            context,

            MaterialPageRoute(
              builder: (_) => screen,
            ),
          );
        },

        child: Text(
          text,

          style: const TextStyle(
            color: Colors.white70,

            fontSize: 13,
          ),
        ),
      ),
    );
  }

  
  static Widget footerColumn(
    String title,
    List<String> items,
  ) {

    return Expanded(
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [

          Text(
            title,

            style: const TextStyle(
              color: Colors.white,

              fontWeight:
                  FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          ...items.map(
            (item) => Padding(
              padding:
                  const EdgeInsets.only(
                      bottom: 6),

              child: Text(
                item,

                style: const TextStyle(
                  color:
                      Colors.white70,

                  fontSize: 13,
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}