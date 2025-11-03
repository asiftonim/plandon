import 'package:get/get.dart';

class ContactTabBarController extends GetxController {
  var selectedIndex = 0.obs;
  final List<String> tabs = [
    "Contacts",
    "Incoming Request",
  ];
  void changeTab(int index) {
    selectedIndex.value = index;
  }
}
