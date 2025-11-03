import 'package:get/get.dart';
import '../../../../core/helper/shared_prefarenses_helper.dart';
import '../../../../core/logging/logger.dart';
import '../../../../core/service_class/network_caller/repository/network_caller.dart';
import '../../../../core/utils/constants/app_const.dart';
import '../../../../core/utils/constants/app_urls.dart';
import '../../../../core/utils/constants/custom_toast.dart';
import '../../model/single_plan_model.dart';

class DetailsScreenController extends GetxController {
  SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();

  //===================== get me ===========================
  Rx<GetSingleEventModel> singleEventModel = GetSingleEventModel().obs;
  Rx<RxStatus> singleEventLoading = Rx<RxStatus>(RxStatus.success());
  Future<void> getSingleEvent(String eventId) async {
    singleEventLoading.value = RxStatus.loading();

    try {
      if (preferencesHelper.getString(AppConstants.accessToken) == null) {
        return;
      }
      final response = await NetworkCaller().getRequest(
        AppUrls.singlePlan(eventId),
        token: preferencesHelper.getString(AppConstants.accessToken),
      );
      AppLoggerHelper.info("respinse ${response.isSuccess}");
      AppLoggerHelper.info("respinse ${response.responseData}");

      if (response.isSuccess) {
        singleEventLoading.value = RxStatus.success();
        singleEventModel.value = GetSingleEventModel(
          success: true,
          message: "Details retrieved successfully",
          data: Data.fromJson(response.responseData),
        );
      } else if (response.statusCode == 404) {
        showCustomSnackBar("Account Not Found", isError: true);
        singleEventLoading.value = RxStatus.error();
      } else {
        showCustomSnackBar(
          "Error: ${response.responseData['message']}",
          isError: true,
        );
        singleEventLoading.value = RxStatus.error();
      }
    } catch (e) {
      AppLoggerHelper.error("Error: $e");
      singleEventLoading.value = RxStatus.error();
    } finally {
      singleEventLoading.value = RxStatus.success();
    }
  }
}
