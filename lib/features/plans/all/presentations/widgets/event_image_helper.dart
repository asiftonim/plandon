

import '../../../../../core/utils/constants/icon_path.dart';

class EventImageHelper {
  static String getEventImage(String eventType) {
    switch (eventType) {
      case "family":
        return IconPath.familyEventIcon;
      case "hangout":
        return IconPath.hangoutEventIcon;
      case "other":
        return IconPath.otherEventIcon;
      case "work":
        return IconPath.workEventIcon;
      case "date":
        return IconPath.dateEventIcon;
      default:
        return IconPath.otherEventIcon;
    }
  }
  static String getEventName(String eventType) {
    switch (eventType) {
      case "family":
        return "Family Event";
      case "hangout":
        return "Hangout Event";
      case "other":
        return "Other";
      case "work":
        return "Work Event";
      case "date":
        return "Date Event";
      default:
        return "Other";
    }
  }
}
