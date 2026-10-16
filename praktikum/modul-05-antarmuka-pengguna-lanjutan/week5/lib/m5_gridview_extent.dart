import 'package:flutter/material.dart';
// extent kepake buat yang fleksibel, kalo count kepake buat yang fix

class M5GridviewExtent extends StatelessWidget {
  const M5GridviewExtent({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.extent(
      maxCrossAxisExtent: 200,
      children: [
        for (int index = 0; index < 150; index++) Container(
          color: Colors.blue[100 * ((index % 8) + 1)],
          child: Text("Item $index"), // cuma bs nerima sting. antara pake .toString() ato pake $index
        )
      ]
    );
  }
}