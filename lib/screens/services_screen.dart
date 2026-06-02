import 'package:flutter/material.dart';

import '../widgets/navbar.dart';
import '../widgets/footer.dart';
import 'workers_screen.dart';

class ServicesScreen extends StatelessWidget {
  const ServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final services = [

      {
        "title": "Vodoinstalacije",
        "profession": "Vodoinstalater",
        "image": "assets/1.png",
        "workers": "120+ majstora",
        "description":
            "Popravke cijevi, odvodi, slavine i kompletne vodoinstalacije.",
      },

      {
        "title": "Elektroinstalacije",
        "profession": "Elektricar",
        "image": "assets/services/2.png",
        "workers": "95+ majstora",
        "description":
            "Električni kvarovi, instalacije i montaža rasvjete.",
      },

      {
        "title": "Stolarija",
        "profession": "Stolar",
        "image": "assets/services/3.png",
        "workers": "70+ majstora",
        "description":
            "Izrada namještaja, kuhinja i drvnih elemenata.",
      },

      {
        "title": "Molerski radovi",
        "profession": "Moler",
        "image": "assets/services/4.png",
        "workers": "85+ majstora",
        "description":
            "Krečenje stanova, fasade i dekorativni radovi.",
      },

      {
        "title": "Grijanje i klima",
        "profession": "Serviser klima",
        "image": "assets/services/5.png",
        "workers": "50+ majstora",
        "description":
            "Montaža i servis grijanja, bojlera i klima uređaja.",
      },

      {
        "title": "Keramika",
        "profession": "Keramicar",
        "image": "assets/services/6.png",
        "workers": "60+ majstora",
        "description":
            "Postavljanje pločica i keramički radovi svih vrsta.",
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),

      body: Column(
        children: [

          const Navbar(),

          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [

                  
                  Container(
                    width: double.infinity,

                    padding:
                        const EdgeInsets.symmetric(
                      horizontal: 60,
                      vertical: 90,
                    ),

                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Color.fromARGB(
                              255,
                              51,
                              79,
                              109),

                          Color(0xFF1E293B),
                        ],

                        begin: Alignment.topLeft,

                        end:
                            Alignment.bottomRight,
                      ),
                    ),

                    child: Column(
                      children: [

                        const Text(
                          "Sve usluge na jednom mjestu",

                          textAlign:
                              TextAlign.center,

                          style: TextStyle(
                            fontSize: 42,

                            fontWeight:
                                FontWeight.bold,

                            color: Colors.white,
                          ),
                        ),

                        const SizedBox(
                            height: 20),

                        const SizedBox(
                          width: 750,

                          child: Text(
                            "Pregledajte kategorije usluga i pronađite pouzdane majstore širom Bosne i Hercegovine.",

                            textAlign:
                                TextAlign.center,

                            style: TextStyle(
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

                          child:
                              const TextField(
                            decoration:
                                InputDecoration(
                              hintText:
                                  "Pretraži usluge ili majstore...",

                              border:
                                  InputBorder.none,

                              icon: Icon(
                                  Icons.search),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 40),

                  
                  Padding(
                    padding:
                        const EdgeInsets
                            .symmetric(
                      horizontal: 60,
                      vertical: 20,
                    ),

                    child: GridView.builder(
                      shrinkWrap: true,

                      physics:
                          const NeverScrollableScrollPhysics(),

                      itemCount:
                          services.length,

                      gridDelegate:
                          SliverGridDelegateWithFixedCrossAxisCount(

                        crossAxisCount:
                            MediaQuery.of(context)
                                        .size
                                        .width >
                                    1400
                                ? 3
                                : MediaQuery.of(context)
                                            .size
                                            .width >
                                        900
                                    ? 2
                                    : 1,

                        crossAxisSpacing:
                            25,

                        mainAxisSpacing:
                            25,

                        
                        childAspectRatio:
                            0.82,
                      ),

                      itemBuilder:
                          (context, index) {

                        final service =
                            services[index];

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

                              
                              ClipRRect(
                                borderRadius:
                                    const BorderRadius
                                        .vertical(
                                  top:
                                      Radius.circular(
                                          24),
                                ),

                                child:
                                    Image.asset(
                                  service[
                                      "image"]!,

                                  height: 220,

                                  width:
                                      double.infinity,

                                  fit:
                                      BoxFit.cover,
                                ),
                              ),

                              Expanded(
                                child: Padding(
                                  padding:
                                      const EdgeInsets
                                          .all(22),

                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment
                                            .start,

                                    children: [

                                      Text(
                                        service[
                                            "title"]!,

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
                                          height:
                                              10),

                                      Row(
                                        children: [

                                          const Icon(
                                            Icons
                                                .people,

                                            color:
                                                Colors
                                                    .orange,

                                            size:
                                                18,
                                          ),

                                          const SizedBox(
                                              width:
                                                  8),

                                          Text(
                                            service[
                                                "workers"]!,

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
                                              14),

                                      
                                      Text(
                                        service[
                                            "description"]!,

                                        maxLines: 2,

                                        overflow:
                                            TextOverflow
                                                .ellipsis,

                                        style:
                                            const TextStyle(
                                          color:
                                              Colors.grey,

                                          fontSize:
                                              14,

                                          height:
                                              1.6,
                                        ),
                                      ),

                                      const Spacer(),

                                      SizedBox(
                                        width:
                                            double
                                                .infinity,

                                        child:
                                            ElevatedButton(
                                          onPressed:
                                              () {

                                            Navigator
                                                .push(
                                              context,

                                              MaterialPageRoute(
                                                builder:
                                                    (_) =>
                                                        WorkersScreen(
                                                  initialProfession:
                                                      service["profession"]!,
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
                                                  16,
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
                                            "Pregledaj uslugu",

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
                                ),
                              )
                            ],
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 60),

                  const Footer(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}