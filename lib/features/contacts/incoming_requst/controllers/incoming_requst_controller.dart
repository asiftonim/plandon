import 'package:get/get.dart';
import '../../../../core/helper/shared_prefarenses_helper.dart';
import '../../../../core/logging/logger.dart';
import '../../../../core/service_class/network_caller/repository/network_caller.dart';
import '../../../../core/utils/constants/app_const.dart';
import '../../../../core/utils/constants/app_urls.dart';
import '../../../../core/utils/constants/custom_toast.dart';
import '../../contract_list/controllers/all_my_contact_controller.dart';
import '../../model/incoming_request_model.dart';

class incoming_requst_Contacts_Controller extends GetxController {
  final AllMyContactController allMyContactController =
      Get.find<AllMyContactController>();
  // Observable users list
  var users = <Map<String, dynamic>>[
    {
      "name": "Mike Chen",
      "image": "https://i.pravatar.cc/150?img=3",
      "isFavorite": true,
    },
    {
      "name": "Sarah Lee",
      "image": "https://i.pravatar.cc/150?img=5",
      "isFavorite": false,
    },
    {
      "name": "John Smith",
      "image": "https://i.pravatar.cc/150?img=8",
      "isFavorite": true,
    },
    {
      "name": "Mike Chen",
      "image": "https://i.pravatar.cc/150?img=3",
      "isFavorite": true,
    },
    {
      "name": "Sarah Lee",
      "image": "https://i.pravatar.cc/150?img=5",
      "isFavorite": false,
    },
    {
      "name": "John Smith",
      "image": "https://i.pravatar.cc/150?img=8",
      "isFavorite": true,
    },
    {
      "name": "Mike Chen",
      "image": "https://i.pravatar.cc/150?img=3",
      "isFavorite": true,
    },
    {
      "name": "Sarah Lee",
      "image": "https://i.pravatar.cc/150?img=5",
      "isFavorite": false,
    },
    {
      "name": "John Smith",
      "image": "https://i.pravatar.cc/150?img=8",
      "isFavorite": true,
    },
  ].obs;

  // Toggle favorite status
  void toggleFavorite(int index) {
    users[index]["isFavorite"] = !(users[index]["isFavorite"] as bool);
    users.refresh(); // Update UI
  }

  SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();

  @override
  onInit() {
    super.onInit();
    incomingContact();
  }

  Rx<RxStatus> allMyContactLoading = Rx<RxStatus>(RxStatus.success());
  Rx<IncomingRequestContactModel> incomingRequestContactModel =
      IncomingRequestContactModel().obs;
  Future<void> incomingContact() async {
    allMyContactLoading.value = RxStatus.loading();
    try {
      if (preferencesHelper.getString(AppConstants.accessToken) == null) {
        return;
      }
      final response = await NetworkCaller().getRequest(
        AppUrls.incoming,
        token: preferencesHelper.getString(AppConstants.accessToken),
      );
      AppLoggerHelper.info("respinse ${response.isSuccess}");
      AppLoggerHelper.info("respinse ${response.responseData}");

      if (response.isSuccess) {
        final data = response.responseData;
        allMyContactController.getAllMyContact();
        incomingRequestContactModel.value = IncomingRequestContactModel(
          success: true,
          message: "All Incoming contact retrieved successfully",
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

  //==================== acept request ===================//

  Rx<RxStatus> acceptRequestLoading = Rx<RxStatus>(RxStatus.success());

  Future<void> acceptRequest(String id) async {
    acceptRequestLoading.value = RxStatus.loading();
    try {
      if (preferencesHelper.getString(AppConstants.accessToken) == null) {
        return;
      }
      final response = await NetworkCaller().patchRequest(
        AppUrls.accept(id),
        token: preferencesHelper.getString(AppConstants.accessToken),
      );
      AppLoggerHelper.info("respinse ${response.isSuccess}");
      AppLoggerHelper.info("respinse ${response.responseData}");

      if (response.isSuccess) {
        incomingContact();
        refresh();
        acceptRequestLoading.value = RxStatus.success();
      } else if (response.statusCode == 404) {
        showCustomSnackBar("Account Not Found", isError: true);
        acceptRequestLoading.value = RxStatus.error();
      } else {
        showCustomSnackBar(
          "Error: ${response.responseData['message']}",
          isError: true,
        );
        acceptRequestLoading.value = RxStatus.error();
      }
    } catch (e) {
      AppLoggerHelper.error("Error: $e");
      acceptRequestLoading.value = RxStatus.error();
    } finally {
      acceptRequestLoading.value = RxStatus.success();
    }
  }

  //==================== reject request ===================//

  Rx<RxStatus> rejectRequestLoading = Rx<RxStatus>(RxStatus.success());

  Future<void> rejectRequest(String id) async {
    rejectRequestLoading.value = RxStatus.loading();
    try {
      if (preferencesHelper.getString(AppConstants.accessToken) == null) {
        return;
      }
      final response = await NetworkCaller().patchRequest(
        AppUrls.reject(id),
        token: preferencesHelper.getString(AppConstants.accessToken),
      );
      AppLoggerHelper.info("respinse ${response.isSuccess}");
      AppLoggerHelper.info("respinse ${response.responseData}");

      if (response.isSuccess) {
        incomingContact();
        refresh();
        rejectRequestLoading.value = RxStatus.success();
      } else if (response.statusCode == 404) {
        showCustomSnackBar("Account Not Found", isError: true);
        rejectRequestLoading.value = RxStatus.error();
      } else {
        showCustomSnackBar(
          "Error: ${response.responseData['message']}",
          isError: true,
        );
        rejectRequestLoading.value = RxStatus.error();
      }
    } catch (e) {
      AppLoggerHelper.error("Error: $e");
      rejectRequestLoading.value = RxStatus.error();
    } finally {
      rejectRequestLoading.value = RxStatus.success();
    }
  }
}
