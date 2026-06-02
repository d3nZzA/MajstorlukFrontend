import 'package:flutter/material.dart';

import '../screens/workers_screen.dart';

class ServicesSection extends StatelessWidget {
  const ServicesSection({super.key});

  @override
  Widget build(BuildContext context) {

    final services = [
      {
        "title": "Vodoinstalacije",
        "image": "assets/1.png",
        "profession": "Vodoinstalater",
      },
      {
        "title": "Elektroinstalacije",
        "image": "assets/services/2.png",
        "profession": "Električar",
      },
      {
        "title": "Stolarija",
        "image": "assets/services/3.png",
        "profession": "Stolar",
      },
      {
        "title": "Molerski radovi",
        "image": "assets/services/4.png",
        "profession": "Moler",
      },
      {
        "title": "Grijanje",
        "image": "assets/services/5.png",
        "profession": "Serviser klima",
      },
      {
        "title": "Keramika",
        "image": "assets/services/6.png",
        "profession": "Keramičar",
      },
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 40,
        vertical: 40,
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const Text(
            "Najtraženije usluge",

            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0D1B2A),
            ),
          ),

          const SizedBox(height: 10),

          const Text(
            "Pronađite najbolje ocijenjene majstore za najpopularnije usluge.",

            style: TextStyle(
              color: Colors.grey,
              fontSize: 15,
            ),
          ),

          const SizedBox(height: 30),

          GridView.builder(
            shrinkWrap: true,
            physics:
                const NeverScrollableScrollPhysics(),

            itemCount: services.length,

            gridDelegate:
                SliverGridDelegateWithFixedCrossAxisCount(

              crossAxisCount:
                  MediaQuery.of(context).size.width > 1400
                      ? 6
                      : MediaQuery.of(context).size.width > 1100
                          ? 4
                          : MediaQuery.of(context).size.width > 700
                              ? 3
                              : 2,

              crossAxisSpacing: 22,
              mainAxisSpacing: 22,

              childAspectRatio:
                  MediaQuery.of(context).size.width < 700
                      ? 0.72
                      : 0.82,
            ),

            itemBuilder: (context, index) {

              final service = services[index];

              return MouseRegion(
                cursor:
                    SystemMouseCursors.click,

                child: GestureDetector(

                  onTap: () {

                    Navigator.push(
                      context,

                      MaterialPageRoute(
                        builder: (_) =>
                            WorkersScreen(
                          initialProfession:
                              service["profession"]
                                  .toString(),
                        ),
                      ),
                    );
                  },

                  child: AnimatedContainer(
                    duration:
                        const Duration(
                            milliseconds: 180),

                    decoration: BoxDecoration(
                      color: Colors.white,

                      borderRadius:
                          BorderRadius.circular(
                              22),

                      border: Border.all(
                        color: Colors.orange
                            .withOpacity(0.20),

                        width: 1.3,
                      ),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.black
                              .withOpacity(0.05),

                          blurRadius: 18,

                          offset:
                              const Offset(0, 8),
                        ),
                      ],
                    ),

                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,

                      children: [

                       
                        Container(
                          margin:
                              const EdgeInsets.all(8),

                          decoration:
                              BoxDecoration(
                            borderRadius:
                                BorderRadius.circular(
                                    18),

                            border: Border.all(
                              color: Colors.orange
                                  .withOpacity(0.18),

                              width: 1.6,
                            ),
                          ),

                          child: ClipRRect(
                            borderRadius:
                                BorderRadius.circular(
                                    16),

                            child: Image.asset(
                              service["image"]!,

                              height:
                                  MediaQuery.of(context)
                                              .size
                                              .width <
                                          900
                                      ? 110
                                      : 140,

                              width:
                                  double.infinity,

                              fit: BoxFit.cover,
                            ),
                          ),
                        ),

                        
                        Expanded(
                          child: Padding(
                            padding:
                                const EdgeInsets.symmetric(
                              horizontal: 15,
                              vertical: 10,
                            ),

                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,

                              mainAxisAlignment:
                                  MainAxisAlignment.center,

                              children: [

                                Text(
                                  service["title"]!,

                                  maxLines: 2,

                                  overflow:
                                      TextOverflow.ellipsis,

                                  style:
                                      const TextStyle(
                                    fontWeight:
                                        FontWeight.bold,

                                    fontSize: 15,

                                    color:
                                        Color(0xFF0D1B2A),
                                  ),
                                ),

                                const SizedBox(
                                    height: 10),

                                Row(
                                  children: const [

                                    Text(
                                      "Pogledaj majstore",

                                      style: TextStyle(
                                        color:
                                            Colors.orange,

                                        fontSize: 13,

                                        fontWeight:
                                            FontWeight.w700,
                                      ),
                                    ),

                                    SizedBox(width: 6),

                                    Icon(
                                      Icons.arrow_forward,

                                      size: 15,

                                      color:
                                          Colors.orange,
                                    )
                                  ],
                                ),
                              ],
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              );
            },
          )
        ],
      ),
    );
  }
}