import 'package:get/get.dart';

class PlantsTabBarController extends GetxController {
  var selectedIndex = 0.obs;

  final List<String> tabs = [
    "All",
    "My Plans",
    "Invites",
    "Going Soon",
    "Cancelled",
    "History"
  ];

  void changeTab(int index) {
    selectedIndex.value = index;
  }
}
