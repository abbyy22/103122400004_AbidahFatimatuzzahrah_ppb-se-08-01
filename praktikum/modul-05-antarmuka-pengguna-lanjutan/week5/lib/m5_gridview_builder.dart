// ketik stl biar langsung nganu. 
import 'package:flutter/material.dart';

class M5GridviewBuilder extends StatelessWidget {
  const M5GridviewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    List buah = [ "Apel", "Jeruk", "Mangga", "Pisang", "Semangka", "Melon", "Nanas"];

    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,  // jumlah item dalam 1 baris
        mainAxisSpacing: 10, // jarak antar item di vertical
        crossAxisSpacing: 10, // jarak antar item di horizontal
      ),

      itemBuilder: (context, index) => Container(
        color: Colors.red[100 * ((index % 8) + 1)],
        child: Text(buah[index]),
      ),

      itemCount: buah.length, // jumlah item yang akan ditampilkan
      
    ); // 2 item ini harus diisi
  }
}

