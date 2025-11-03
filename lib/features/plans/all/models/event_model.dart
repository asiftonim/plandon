class EventModel {
  final String title;
  final String host;
  final String eventType;
  final String date;
  final String location;
  final String status; // Past, Accepted, Canceled, Default

  EventModel({
    required this.title,
    required this.host,
    required this.eventType,
    required this.date,
    required this.location,
    required this.status,
  });
}
