import 'package:get/get.dart';

class AutoCancleCounterController extends GetxController {
  RxInt count = 0.obs;
  void increment() => count.value++;
  void decrement() {
    if(count.value > 0) count.value--;
  }
}
