import 'package:get/get.dart';
import '../../../../core/helper/shared_prefarenses_helper.dart';
import '../../../../core/logging/logger.dart';
import '../../../../core/service_class/network_caller/repository/network_caller.dart';
import '../../../../core/utils/constants/app_const.dart';
import '../../../../core/utils/constants/app_urls.dart';
import '../../../../core/utils/constants/custom_toast.dart';
import '../../model/all_my_contact_model.dart';

class AllMyContactController extends GetxController {
  SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();

  @override
  onInit() {
    super.onInit();
    getAllMyContact();
  }

  Rx<RxStatus> allMyContactLoading = Rx<RxStatus>(RxStatus.success());
  Rx<AllMyContactModel> allMyContactModel = AllMyContactModel().obs;
  Future<void> getAllMyContact() async {
    allMyContactLoading.value = RxStatus.loading();
    try {
      if (preferencesHelper.getString(AppConstants.accessToken) == null) {
        return;
      }
      final response = await NetworkCaller().getRequest(
        AppUrls.contactList,
        token: preferencesHelper.getString(AppConstants.accessToken),
      );
      AppLoggerHelper.info("respinse ${response.isSuccess}");
      AppLoggerHelper.info("respinse ${response.responseData}");

      if (response.isSuccess) {
        final data = response.responseData;
        allMyContactModel.value = AllMyContactModel(
          success: true,
          message: "All contact retrieved successfully",
          data: (data as List).map((e) => Datum.fromJson(e)).toList(),
        );
        allMyContactLoading.value = RxStatus.success();
      } else if (response.statusCode == 404) {
        showCustomSnackBar("Account Not Found", isError: true);
        allMyContactLoading.value = RxStatus.error();
      } else {
        showCustomSnackBar(
          "Error: ${response.responseData['message']}",
          isError: true,
        );
        allMyContactLoading.value = RxStatus.error();
      }
    } catch (e) {
      AppLoggerHelper.error("Error: $e");
      allMyContactLoading.value = RxStatus.error();
    } finally {
      allMyContactLoading.value = RxStatus.success();
    }
  }

  //==================== block request ===================//

  Rx<RxStatus> blockRequestLoading = Rx<RxStatus>(RxStatus.success());
  Future<void> blockContact(String id) async {
    blockRequestLoading.value = RxStatus.loading();
    try {
      if (preferencesHelper.getString(AppConstants.accessToken) == null) {
        return;
      }
      final response = await NetworkCaller().patchRequest(
        AppUrls.block(id),
        token: preferencesHelper.getString(AppConstants.accessToken),
      );
      AppLoggerHelper.info("respinse ${response.isSuccess}");
      AppLoggerHelper.info("respinse ${response.responseData}");

      if (response.isSuccess) {
        getAllMyContact();
        refresh();
        blockRequestLoading.value = RxStatus.success();
      } else if (response.statusCode == 404) {
        showCustomSnackBar("Account Not Found", isError: true);
        blockRequestLoading.value = RxStatus.error();
      } else {
        showCustomSnackBar(
          "Error: ${response.responseData['message']}",
          isError: true,
        );
        blockRequestLoading.value = RxStatus.error();
      }
    } catch (e) {
      AppLoggerHelper.error("Error: $e");
      blockRequestLoading.value = RxStatus.error();
    } finally {
      blockRequestLoading.value = RxStatus.success();
    }
  }

  //==================== favorite request ===================//

  Rx<RxStatus> favoriteContactLoading = Rx<RxStatus>(RxStatus.success());
  Future<void> favoriteContact(String id) async {
    favoriteContactLoading.value = RxStatus.loading();
    try {
      if (preferencesHelper.getString(AppConstants.accessToken) == null) {
        return;
      }
      final response = await NetworkCaller().patchRequest(
        AppUrls.favorite(id),
        token: preferencesHelper.getString(AppConstants.accessToken),
      );
      AppLoggerHelper.info("respinse ${response.isSuccess}");
      AppLoggerHelper.info("respinse ${response.responseData}");

      if (response.isSuccess) {
        getAllMyContact();
        refresh();
        favoriteContactLoading.value = RxStatus.success();
      } else if (response.statusCode == 404) {
        showCustomSnackBar("Account Not Found", isError: true);
        favoriteContactLoading.value = RxStatus.error();
      } else {
        showCustomSnackBar(
          "Error: ${response.responseData['message']}",
          isError: true,
        );
        favoriteContactLoading.value = RxStatus.error();
      }
    } catch (e) {
      AppLoggerHelper.error("Error: $e");
      favoriteContactLoading.value = RxStatus.error();
    } finally {
      favoriteContactLoading.value = RxStatus.success();
    }
  }

  //==================== remove request ===================//

  Rx<RxStatus> removeContactLoading = Rx<RxStatus>(RxStatus.success());
  Future<void> removeContact(String id) async {
    removeContactLoading.value = RxStatus.loading();
    try {
      if (preferencesHelper.getString(AppConstants.accessToken) == null) {
        return;
      }
      final response = await NetworkCaller().patchRequest(
        AppUrls.remove(id),
        token: preferencesHelper.getString(AppConstants.accessToken),
      );
      AppLoggerHelper.info("respinse ${response.isSuccess}");
      AppLoggerHelper.info("respinse ${response.responseData}");

      if (response.isSuccess) {
        getAllMyContact();
        refresh();
        removeContactLoading.value = RxStatus.success();
      } else if (response.statusCode == 404) {
        showCustomSnackBar("Account Not Found", isError: true);
        removeContactLoading.value = RxStatus.error();
      } else {
        showCustomSnackBar(
          "Error: ${response.responseData['message']}",
          isError: true,
        );
        removeContactLoading.value = RxStatus.error();
      }
    } catch (e) {
      AppLoggerHelper.error("Error: $e");
      removeContactLoading.value = RxStatus.error();
    } finally {
      removeContactLoading.value = RxStatus.success();
    }
  }
}
