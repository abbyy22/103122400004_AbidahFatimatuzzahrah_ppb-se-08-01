import 'package:flutter/material.dart';

class M5GridviewCount extends StatelessWidget {
  const M5GridviewCount({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 4,
      children: [
        for (int index = 0; index < 150; index++) Container(
          color: Colors.blue[100 * ((index % 8) + 1)],
          child: Text("Item $index"), // cuma bs nerima sting. antara pake .toString() ato pake $index
        )
      ]
    );
  }
}