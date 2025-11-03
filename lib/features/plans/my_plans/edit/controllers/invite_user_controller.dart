import 'package:get/get.dart';
import '../models/invite_user_model.dart';

class InviteUserController extends GetxController {
  var users = <InviteUser>[].obs;
  var selectedUsers = <InviteUser>[].obs;

  // For People Search
  var filteredContacts = <InviteUser>[].obs;
  var filteredOthers = <InviteUser>[].obs;

  // For Host Search
  var filteredContactsForHost = <InviteUser>[].obs;
  var filteredOthersForHost = <InviteUser>[].obs;

  var selectedHost = Rxn<InviteUser>();

  @override
  void onInit() {
    super.onInit();
    users.addAll([
      InviteUser(name: "Mike Chen", imageUrl: "https://randomuser.me/api/portraits/men/1.jpg"),
      InviteUser(name: "Sarah Johnson", imageUrl: "https://randomuser.me/api/portraits/women/2.jpg"),
      InviteUser(name: "David Kim", imageUrl: "https://randomuser.me/api/portraits/men/3.jpg"),
      InviteUser(name: "Sa Johnson", imageUrl: "https://randomuser.me/api/portraits/women/2.jpg"),
      InviteUser(name: "Sm Johnson", imageUrl: "https://randomuser.me/api/portraits/women/2.jpg"),
    ]);
  }

  /// People search
  void filterUsers(String query) {
    if (query.isEmpty) {
      filteredContacts.clear();
      filteredOthers.clear();
      return;
    }

    filteredContacts.value = users
        .where((user) =>
    isContact(user) &&
        !selectedUsers.contains(user) &&
        user.name.toLowerCase().contains(query.toLowerCase()))
        .toList();

    filteredOthers.value = users
        .where((user) =>
    !isContact(user) &&
        !selectedUsers.contains(user) &&
        user.name.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }

  /// ✅ Host search
  void filterHosts(String query) {
    if (query.isEmpty) {
      filteredContactsForHost.clear();
      filteredOthersForHost.clear();
      return;
    }

    filteredContactsForHost.value = users
        .where((user) =>
    isContact(user) &&
        user.name.toLowerCase().contains(query.toLowerCase()))
        .toList();

    filteredOthersForHost.value = users
        .where((user) =>
    !isContact(user) &&
        user.name.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }

  /// Example: define your contact logic here
  bool isContact(InviteUser user) {
    return user.name.startsWith("S");
  }

  void addUserToSelected(InviteUser user) {
    selectedUsers.add(user);
    filterUsers("");
  }

  void removeUserFromSelected(int index) {
    selectedUsers.removeAt(index);
    filterUsers("");
  }

  void setHost(InviteUser user) {
    selectedHost.value = user;
    filterUsers("");
  }

  void removeHost() {
    selectedHost.value = null;
    filterUsers("");
  }
}
