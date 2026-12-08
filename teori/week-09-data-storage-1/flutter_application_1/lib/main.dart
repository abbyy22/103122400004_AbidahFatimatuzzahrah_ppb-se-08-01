import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'countController.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    Countcontroller countController = Get.put(Countcontroller());

    return MaterialApp(
      home: Scaffold(body: Column(mainAxisAlignment: MainAxisAlignment.center, 
      children: [
        Obx(() => Text(countController.count.toString())),
        ElevatedButton(onPressed: () {countController.increment();}, child: Icon(Icons.add)),
        ElevatedButton(onPressed: () {countController.decrement();}, child: Icon(Icons.minimize)),
        ]))
    );
  }
}