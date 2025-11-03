import 'package:get/get.dart';
import '../../../../core/helper/shared_prefarenses_helper.dart';
import '../../../../core/logging/logger.dart';
import '../../../../core/service_class/network_caller/repository/network_caller.dart';
import '../../../../core/utils/constants/app_const.dart';
import '../../../../core/utils/constants/app_urls.dart';
import '../../../../core/utils/constants/custom_toast.dart';
import '../../model/all_plan_model.dart';
import '../models/event_model.dart';

class AllEventController extends GetxController {
  SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();

  var events = <EventModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    getPlan();
  }

  Rx<RxStatus> allEventLoading = Rx<RxStatus>(RxStatus.success());
  Rx<AllPlanModel> allEventModel = AllPlanModel().obs;
  Future<void> getPlan({
    bool? eventsInvitedTo,
    bool? eventsCreatedByMe,
    bool? eventsAccepted,
    bool? eventsDeclined,
    bool? pastEvent,
    bool? eventsGoing,
    bool? eventsNotGoing,
  }) async {
    allEventLoading.value = RxStatus.loading();
    try {
      if (preferencesHelper.getString(AppConstants.accessToken) == null) {
        return;
      }
      final response = await NetworkCaller().getRequest(
        AppUrls.buildPlansPath(
          eventsInvitedTo: eventsInvitedTo,
          eventsCreatedByMe: eventsCreatedByMe,
          eventsAccepted: eventsAccepted,
          eventsCancelled: eventsDeclined,
          pastEvent: pastEvent,
          eventsGoing: eventsGoing,
          eventsNotGoing: eventsNotGoing,
        ),
        token: preferencesHelper.getString(AppConstants.accessToken),
      );
      AppLoggerHelper.info("respinse ${response.isSuccess}");
      AppLoggerHelper.info("respinse ${response.responseData}");

      if (response.isSuccess) {
        final data = response.responseData;
        allEventModel.value = AllPlanModel(
          success: true,
          message: "All plans retrieved successfully",
          data: Data.fromJson(data),
        );
        allEventLoading.value = RxStatus.success();
      } else if (response.statusCode == 404) {
        showCustomSnackBar("Account Not Found", isError: true);
        allEventLoading.value = RxStatus.error();
      } else {
        showCustomSnackBar(
          "Error: ${response.responseData['message']}",
          isError: true,
        );
        allEventLoading.value = RxStatus.error();
      }
    } catch (e) {
      AppLoggerHelper.error("Error: $e");
      allEventLoading.value = RxStatus.error();
    } finally {
      allEventLoading.value = RxStatus.success();
    }
  }

  //=========== accept And Cancel ================
  Rx<RxStatus> acceptAndCancelLoading = Rx<RxStatus>(RxStatus.success());
  Future<void> acceptAndCancel(
    String eventId,
    bool isSecret,
    bool isAccept,
  ) async {
    acceptAndCancelLoading.value = RxStatus.loading();
    final body = {
      "rsvpStatus": isAccept ? "accepted" : "cancelled", //accepted | cancelled
      "isSecret": isSecret, // true | false (optional) private
    };

    try {
      final response = await NetworkCaller().patchRequest(
        AppUrls.acceptAndCancel(eventId),
        body: body,
        token: preferencesHelper.getString(AppConstants.accessToken),
      );
      AppLoggerHelper.info("respinse ${response.isSuccess}");
      AppLoggerHelper.info("respinse ${response.responseData}");

      if (response.isSuccess) {
        acceptAndCancelLoading.value = RxStatus.success();

        await getPlan(eventsInvitedTo: true);
        showCustomSnackBar(
          "Plan ${isAccept ? "Accepted" : "Cancelled"} Successful",
          isError: false,
        );
      } else if (response.statusCode == 404) {
        showCustomSnackBar("Account Not Found", isError: true);
        acceptAndCancelLoading.value = RxStatus.error();
      } else {
        showCustomSnackBar(
          "Error: ${response.responseData['message']}",
          isError: true,
        );
        acceptAndCancelLoading.value = RxStatus.error();
      }
    } catch (e) {
      AppLoggerHelper.error("Error: $e");
      acceptAndCancelLoading.value = RxStatus.error();
    } finally {
      acceptAndCancelLoading.value = RxStatus.success();
    }
  }

  //=========== rejoin ================
  Rx<RxStatus> rejoinLoading = Rx<RxStatus>(RxStatus.success());
  Future<void> rejoin(String eventId) async {
    acceptAndCancelLoading.value = RxStatus.loading();

    try {
      final response = await NetworkCaller().patchRequest(
        AppUrls.rejoin(eventId),
        token: preferencesHelper.getString(AppConstants.accessToken),
      );
      AppLoggerHelper.info("respinse ${response.isSuccess}");
      AppLoggerHelper.info("respinse ${response.responseData}");

      if (response.isSuccess) {
        acceptAndCancelLoading.value = RxStatus.success();

        await getPlan(eventsInvitedTo: true);
        showCustomSnackBar("Plan Rejoined Successful", isError: false);
      } else if (response.statusCode == 404) {
        showCustomSnackBar("Account Not Found", isError: true);
        acceptAndCancelLoading.value = RxStatus.error();
      } else {
        showCustomSnackBar(
          "Error: ${response.responseData['message']}",
          isError: true,
        );
        acceptAndCancelLoading.value = RxStatus.error();
      }
    } catch (e) {
      AppLoggerHelper.error("Error: $e");
      acceptAndCancelLoading.value = RxStatus.error();
    } finally {
      acceptAndCancelLoading.value = RxStatus.success();
    }
  }
}
