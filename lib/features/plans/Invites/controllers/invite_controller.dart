import 'package:get/get.dart';
import '../../all/models/event_model.dart';


class InviteEventController extends GetxController {
  var events = <EventModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadEvents();
  }

  void loadEvents() {
    events.value = [
      EventModel(
        title: "Family BBQ",
        host: "John Doe",
        eventType: "Other",
        date: "7 Sep 2025 • 08.00 pm",
        location: "Central Park, NY",
        status: "Pending",
      ),
      EventModel(
        title: "Family BBQ",
        host: "John Doe",
        eventType: "Family Event",
        date: "7 Sep 2025 • 08.00 pm",
        location: "Central Park, NY",
        status: "Accepted",
      ),
      EventModel(
        title: "Family BBQ",
        host: "John Doe",
        eventType: "Hangout Event",
        date: "7 Sep 2025 • 08.00 pm",
        location: "Central Park, NY",
        status: "Canceled",
      ),
      EventModel(
        title: "Family BBQ",
        host: "John Doe",
        eventType: "Hangout Event",
        date: "7 Sep 2025 • 08.00 pm",
        location: "Central Park, NY",
        status: "Canceled",
      ),
      EventModel(
        title: "Family BBQ",
        host: "John Doe",
        eventType: "Family Event",
        date: "7 Sep 2025 • 08.00 pm",
        location: "Central Park, NY",
        status: "Past",
      ),
      EventModel(
        title: "Family BBQ",
        host: "John Doe",
        eventType: "Hangout Event",
        date: "7 Sep 2025 • 08.00 pm",
        location: "Central Park, NY",
        status: "Past",
      ),
    ];
  }

}