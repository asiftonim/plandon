import 'package:get/get.dart';

class PrivacyAndConstController extends GetxController {
  var locationSharing = true.obs;
  var personalizedAds = true.obs;
  var searchByPhone = false.obs;
  var searchByEmail = true.obs;
  var invisibleInSearch = false.obs;
  var onlyInvitesFromContacts = false.obs;
}
