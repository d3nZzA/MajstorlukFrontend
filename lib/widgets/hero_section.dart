import 'package:flutter/material.dart';
import 'search_bar.dart';

class HeroSection extends StatelessWidget {

  const HeroSection({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    return Stack(
      children: [

        Container(
          height: 500,

          decoration:
              const BoxDecoration(
            image: DecorationImage(
              image: AssetImage(
                  "assets/hero.png"),

              fit: BoxFit.cover,
            ),
          ),
        ),

        Container(
          height: 500,

          decoration:
              BoxDecoration(
            gradient:
                LinearGradient(
              colors: [
                Colors.black
                    .withOpacity(0.75),

                Colors.black
                    .withOpacity(0.45),
              ],

              begin:
                  Alignment.centerLeft,

              end:
                  Alignment.centerRight,
            ),
          ),
        ),

        Positioned.fill(
          child: Padding(
            padding:
                const EdgeInsets.symmetric(
              horizontal: 60,
            ),

            child: Row(
              children: [

                Expanded(
                  flex: 5,

                  child: Column(
                    mainAxisAlignment:
                        MainAxisAlignment
                            .center,

                    crossAxisAlignment:
                        CrossAxisAlignment
                            .start,

                    children: [

                      const Text(
                        "Pronađi pravog majstora",

                        style: TextStyle(
                          fontSize: 54,

                          color:
                              Colors.white,

                          fontWeight:
                              FontWeight.bold,

                          height: 1.1,
                        ),
                      ),

                      const Text(
                        "za svaki posao.",

                        style: TextStyle(
                          fontSize: 54,

                          color:
                              Colors.orange,

                          fontWeight:
                              FontWeight.bold,

                          height: 1.1,
                        ),
                      ),

                      const SizedBox(
                          height: 25),

                      const SizedBox(
                        width: 550,

                        child: Text(
                          "Brzo, jednostavno i pouzdano. Povezujemo vas sa provjerenim majstorima širom Bosne i Hercegovine.",

                          style: TextStyle(
                            color:
                                Colors.white70,

                            fontSize: 18,

                            height: 1.6,
                          ),
                        ),
                      ),

                      const SizedBox(
                          height: 35),

                      const SizedBox(
                        width: 650,

                        child:
                            SearchBarWidget(),
                      ),
                    ],
                  ),
                ),

                const Expanded(
                  flex: 4,

                  child: SizedBox(),
                ),
              ],
            ),
          ),
        )
      ],
    );
  }
}