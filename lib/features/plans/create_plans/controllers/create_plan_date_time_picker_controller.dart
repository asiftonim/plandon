import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:google_place/google_place.dart';
import '../../../../core/helper/shared_prefarenses_helper.dart';
import '../../../../core/helper/time_helper.dart';
import '../../../../core/logging/logger.dart';
import '../../../../core/service_class/network_caller/repository/network_caller.dart';
import '../../../../core/utils/constants/app_const.dart';
import '../../../../core/utils/constants/app_urls.dart';
import '../../../../core/utils/constants/custom_toast.dart';
import '../../../../routes/app_routes.dart';
import '../../my_plans/edit/controllers/auto_cancel_counter_controller.dart';

class CreatePlanDateTimeController extends GetxController {
  SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();
  final AutoCancleCounterController counterController =
      Get.find<AutoCancleCounterController>();


  @override
  void onInit() {
    super.onInit();

    // searchPeopleController listener
    searchPeopleController.addListener(() {
      searchPeopleText.value = searchPeopleController.text;
    });
    searchHostController.addListener(() {
      searchHostText.value = searchHostController.text;
    });
    googlePlace = GooglePlace(googleApiKey);
  }

  // Observables
  var selectedTime = TimeOfDay.now().obs;
  var selectedDate = DateTime.now().obs;
  var searchPeopleText = ''.obs;
  var searchHostText = ''.obs;
//===========================locations search=============================


  final String googleApiKey = "AIzaSyBVzk0Cka8DEOHbS3zUSZTx29nwxKHn_nk";
  late GooglePlace googlePlace;

  var predictions = <AutocompletePrediction>[].obs;
  var searchController = TextEditingController();
  var selectedLatLng = Rxn<LatLng>();
  var selectedMarker = Rxn<Marker>();
  GoogleMapController? mapController;


  Future<void> searchLocation(String value) async {
    if (value.isEmpty) {
      predictions.clear();
      return;
    }
    var result = await googlePlace.autocomplete.get(value);
    if (result != null && result.predictions != null) {
      predictions.value = result.predictions!;
    }
  }

  /// ================================== Select and show place on map ==================================
  ///
  Future<void> selectPlace(String placeId, String description) async {
    var details = await googlePlace.details.get(placeId);
    if (details != null && details.result != null) {
      var location = details.result!.geometry!.location!;
      LatLng latLng = LatLng(location.lat!, location.lng!);

      selectedLatLng.value = latLng;
      selectedMarker.value = Marker(
        markerId: const MarkerId('selected'),
        position: latLng,
        infoWindow: InfoWindow(title: description),
      );
      predictions.clear();
      searchController.text = description;

      // Move map camera
      mapController?.animateCamera(CameraUpdate.newLatLng(latLng));
    }
  }







  // Pick Time
  Future<void> pickTime(BuildContext context) async {
    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: selectedTime.value,
    );
    if (pickedTime != null) {
      selectedTime.value = pickedTime;
    }
  }

  // Pick Date
  Future<void> pickDate(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedDate.value,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedDate.value = pickedDate;
    }
  }

  // Format Time (hh:mm am/pm)
  String get formattedTime {
    final hour = selectedTime.value.hourOfPeriod.toString().padLeft(2, '0');
    final minute = selectedTime.value.minute.toString().padLeft(2, '0');
    final period = selectedTime.value.period == DayPeriod.am ? "AM" : "PM";
    return "$hour:$minute $period";
  }

  // Format Date (Sep 7 2025)
  String get formattedDate {
    return "${selectedDate.value.day} "
        "${_monthName(selectedDate.value.month)} "
        "${selectedDate.value.year}";
  }

  String _monthName(int month) {
    const months = [
      "Jan",
      "Feb",
      "Mar",
      "Apr",
      "May",
      "Jun",
      "Jul",
      "Aug",
      "Sep",
      "Oct",
      "Nov",
      "Dec",
    ];
    return months[month - 1];
  }

  RxString planType = "Family".obs;

  //============== plan type ================
  final items = [
    {"title": "Family", "isSelected": true},
    {"title": "Work", "isSelected": false},
    {"title": "Date", "isSelected": false},
    {"title": "Hangout", "isSelected": false},
    {"title": "Other", "isSelected": false},
  ].obs;

  void selectItem(int index) {
    for (var i = 0; i < items.length; i++) {
      items[i]["isSelected"] = (i == index);
    }
    if (items[index]["title"] == "Family") {
      planType.value = "Family";
    } else if (items[index]["title"] == "Work") {
      planType.value = "Work";
    } else if (items[index]["title"] == "Date") {
      planType.value = "Date";
    } else if (items[index]["title"] == "Hangout") {
      planType.value = "Hangout";
    } else if (items[index]["title"] == "Other") {
      planType.value = "Other";
    }
    items.refresh();
  }

  //================= controller for create plan ====================
  final TextEditingController eventNameController = TextEditingController();
  final TextEditingController searchplaceController = TextEditingController();
  final TextEditingController placeNameController = TextEditingController();
  final TextEditingController searchPeopleController = TextEditingController();
  final TextEditingController discriptionController = TextEditingController();
  final TextEditingController searchHostController = TextEditingController();

  Rx<RxStatus> createPlanStatus = Rx<RxStatus>(RxStatus.success());
  Future<void> createPlan() async {
    createPlanStatus.value = RxStatus.loading();
    final body = {
      "title": eventNameController.text,
      "description": discriptionController.text,
      "startTime": TimeHelper.convertTo24HourFormat(formattedTime),
      "startDate": TimeHelper.convertDateFormat(formattedDate),
      "placeName": placeNameController.text,
      "location": {"lat": 23.7801, "lng": 90.4006},
      "eventType": planType.value.toLowerCase(),
      "cancelThresholdCount": counterController.count.value,
      "inviteUserIds": [],
      "hostUserIds": [],
    };

    try {
      final response = await NetworkCaller().postRequest(
        AppUrls.plansCreate,
        body: body,
        token: preferencesHelper.getString(AppConstants.accessToken),
      );
      AppLoggerHelper.info("respinse ${response.isSuccess}");
      AppLoggerHelper.info("respinse ${response.responseData}");

      if (response.isSuccess) {
        createPlanStatus.value = RxStatus.success();
        AppRouter.route.pop();

        showCustomSnackBar("Plan Created Successful", isError: false);
      } else if (response.statusCode == 404) {
        showCustomSnackBar("Account Not Found", isError: true);
        createPlanStatus.value = RxStatus.error();
      } else {
        showCustomSnackBar(
          "Error: ${response.responseData['message']}",
          isError: true,
        );
        createPlanStatus.value = RxStatus.error();
      }
    } catch (e) {
      AppLoggerHelper.error("Error: $e");
      createPlanStatus.value = RxStatus.error();
    } finally {
      createPlanStatus.value = RxStatus.success();
    }
  }
}
