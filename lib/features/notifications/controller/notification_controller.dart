import 'package:get/get.dart';
import '../../../core/helper/shared_prefarenses_helper.dart';
import '../../../core/logging/logger.dart';
import '../../../core/service_class/network_caller/repository/network_caller.dart';
import '../../../core/utils/constants/app_const.dart';
import '../../../core/utils/constants/app_urls.dart';
import '../../../core/utils/constants/custom_toast.dart';
import '../model/notification_model.dart';

class NotificationController extends GetxController {
  @override
  void onInit() {
    getNotification();
    super.onInit();
  }

  SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();

  //===================== get me ===========================
  Rx<NotificationModel> notificationModel = NotificationModel().obs;
  Rx<RxStatus> profileLoading = Rx<RxStatus>(RxStatus.success());
  Future<void> getNotification() async {
    profileLoading.value = RxStatus.loading();

    try {
      if (preferencesHelper.getString(AppConstants.accessToken) == null) {
        return;
      }
      final response = await NetworkCaller().getRequest(
        AppUrls.notification,
        token: preferencesHelper.getString(AppConstants.accessToken),
      );
      AppLoggerHelper.info("respinse ${response.isSuccess}");
      AppLoggerHelper.info("respinse ${response.responseData}");

      if (response.isSuccess) {
        profileLoading.value = RxStatus.success();
        notificationModel.value = NotificationModel(
          success: true,
          message: "Notification retrieved successfully",
          data: (response.responseData as List)
              .map((e) => Datum.fromJson(e))
              .toList(),
        );
      } else if (response.statusCode == 404) {
        showCustomSnackBar("Account Not Found", isError: true);
        profileLoading.value = RxStatus.error();
      } else {
        showCustomSnackBar(
          "Error: ${response.responseData['message']}",
          isError: true,
        );
        profileLoading.value = RxStatus.error();
      }
    } catch (e) {
      AppLoggerHelper.error("Error: $e");
      profileLoading.value = RxStatus.error();
    } finally {
      profileLoading.value = RxStatus.success();
    }
  }
}

