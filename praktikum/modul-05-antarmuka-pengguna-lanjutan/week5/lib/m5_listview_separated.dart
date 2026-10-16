import 'package:flutter/material.dart';

class SeparatedListview extends StatelessWidget {
  const SeparatedListview({super.key});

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
    return ListView.separated(
      itemCount: mobil.length,
      itemBuilder: (context, index) {
        return ListTile(
          leading: CircleAvatar(child: Text(mobil[index][0])),
          title: Text(mobil[index]),
        );
      },
      separatorBuilder: (context, index) => const Divider(
        color: Colors.black,
      ),
    );
  }
}