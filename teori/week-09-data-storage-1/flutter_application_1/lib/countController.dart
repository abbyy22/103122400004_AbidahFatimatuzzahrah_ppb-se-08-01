import 'package:get/get.dart';

class Countcontroller extends GetxController {
  RxInt count = 0.obs; // obs itu biar bisa di update secara realtime, rxInt itu tipe data bawaan dari getx

  void increment() {
    count.value++; // value itu untuk mengakses nilai dari count
  }

  void decrement() {
    count.value--;
  }
}