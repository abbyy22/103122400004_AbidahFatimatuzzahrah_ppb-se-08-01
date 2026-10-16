import 'package:flutter/material.dart';

class BuilderListview extends StatelessWidget {
  const BuilderListview({super.key});

  @override
  Widget build(BuildContext context) {
    const mobil = [
      "Avanza",
      "Xenia",
      "Ertiga",
      "Innova",
      "Fortuner",
      "Pajero",
      "Xpander"
    ];
    return ListView.builder(
      itemCount: mobil.length,
      itemBuilder: (context, index) {
        return ListTile(
          leading: CircleAvatar(child: Text(mobil[index][0])),
          title: Text(mobil[index]),
        );
      },
    );
  }
}