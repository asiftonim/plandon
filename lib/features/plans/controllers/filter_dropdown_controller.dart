import 'package:get/get.dart';

class FilterController extends GetxController {
  var isDropdownOpen = false.obs;

  void toggleDropdown() => isDropdownOpen.value = !isDropdownOpen.value;
  void closeDropdown() => isDropdownOpen.value = false;
}