import 'package:get/get.dart';

class ContactsController extends GetxController {
  // Observable users list
  var users = <Map<String, dynamic>>[
    {"name": "Mike Chen", "image": "https://i.pravatar.cc/150?img=3", "isFavorite": true},
    {"name": "Sarah Lee", "image": "https://i.pravatar.cc/150?img=5", "isFavorite": false},
    {"name": "John Smith", "image": "https://i.pravatar.cc/150?img=8", "isFavorite": true},
    {"name": "Mike Chen", "image": "https://i.pravatar.cc/150?img=3", "isFavorite": true},
    {"name": "Sarah Lee", "image": "https://i.pravatar.cc/150?img=5", "isFavorite": false},
    {"name": "John Smith", "image": "https://i.pravatar.cc/150?img=8", "isFavorite": true},
    {"name": "Mike Chen", "image": "https://i.pravatar.cc/150?img=3", "isFavorite": true},
    {"name": "Sarah Lee", "image": "https://i.pravatar.cc/150?img=5", "isFavorite": false},
    {"name": "John Smith", "image": "https://i.pravatar.cc/150?img=8", "isFavorite": true},
  ].obs;

  // Toggle favorite status
  void toggleFavorite(int index) {
    users[index]["isFavorite"] = !(users[index]["isFavorite"] as bool);
    users.refresh(); // Update UI
  }
}
