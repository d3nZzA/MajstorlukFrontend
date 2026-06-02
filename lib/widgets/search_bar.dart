import 'package:flutter/material.dart';

import '../screens/workers_screen.dart';

class SearchBarWidget extends StatefulWidget {

  const SearchBarWidget({
    super.key,
  });

  @override
  State<SearchBarWidget> createState() =>
      _SearchBarWidgetState();
}

class _SearchBarWidgetState
    extends State<SearchBarWidget> {

  final controller =
      TextEditingController();

  @override
  Widget build(BuildContext context) {

    return Container(
      constraints:
          const BoxConstraints(
        maxWidth: 600,
      ),

      padding:
          const EdgeInsets.all(5),

      decoration:
          BoxDecoration(
        color: Colors.white,

        borderRadius:
            BorderRadius.circular(
                30),

        boxShadow: [
          BoxShadow(
            color: Colors.black
                .withOpacity(0.05),

            blurRadius: 12,

            offset:
                const Offset(0, 5),
          ),
        ],
      ),

      child: Row(
        children: [

          Expanded(
            child: TextField(
              controller:
                  controller,

              onSubmitted:
                  (value) {

                Navigator.push(
                  context,

                  MaterialPageRoute(
                    builder: (_) =>
                        WorkersScreen(
                      initialSearch:
                          controller.text,
                    ),
                  ),
                );
              },

              decoration:
                  const InputDecoration(
                hintText:
                    "Pretraži majstore ili lokaciju...",

                border:
                    InputBorder.none,

                contentPadding:
                    EdgeInsets.symmetric(
                  horizontal: 20,
                ),
              ),
            ),
          ),

          ElevatedButton(
            onPressed: () {

              Navigator.push(
                context,

                MaterialPageRoute(
                  builder: (_) =>
                      WorkersScreen(
                    initialSearch:
                        controller.text,
                  ),
                ),
              );
            },

            style:
                ElevatedButton.styleFrom(
              backgroundColor:
                  Colors.orange,

              elevation: 0,

              shape:
                  const StadiumBorder(),
            ),

            child: const Padding(
              padding:
                  EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 16,
              ),

              child: Text(
                "Pretraži",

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
}