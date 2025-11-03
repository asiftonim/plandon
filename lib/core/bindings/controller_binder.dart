import 'package:get/get.dart';


import '../../features/authentication/controller/auth_controller.dart';
import '../../features/authentication/forgot password/controllers/forgot_password_otp_controller.dart';
import '../../features/authentication/login/controllers/checkbox_controller.dart';
import '../../features/authentication/otp/controllers/otp_controller.dart';
import '../../features/authentication/signup/controllers/checkbox_controller.dart';
import '../../features/contacts/contract_list/controllers/all_my_contact_controller.dart';
import '../../features/contacts/contract_list/controllers/contact_list_controller.dart';
import '../../features/contacts/controllers/contact_tab_bar_controller.dart';
import '../../features/contacts/incoming_requst/controllers/incoming_requst_controller.dart';
import '../../features/notifications/controller/notification_controller.dart';
import '../../features/plans/Cancelled/controllars/cancelled_controllar.dart';
import '../../features/plans/History/controllers/history_controllars.dart';
import '../../features/plans/Invites/controllers/invite_controller.dart';
import '../../features/plans/all/controllers/all_event_controllers.dart';
import '../../features/plans/all/controllers/details_screen_controller.dart';
import '../../features/plans/controllers/plants_tavbar_controller.dart';
import '../../features/plans/create_plans/controllers/create_plan_date_time_picker_controller.dart';
import '../../features/plans/going soon/controllers/going_soon_controllers.dart';
import '../../features/plans/my_plans/controllers/my_plants_event_controllers.dart';
import '../../features/plans/my_plans/edit/controllers/auto_cancel_counter_controller.dart';
import '../../features/plans/my_plans/edit/controllers/date_time_picker_controller.dart';
import '../../features/plans/my_plans/edit/controllers/invite_user_controller.dart';
import '../../features/plans/my_plans/edit/controllers/plan_type_controllers.dart';
import '../../features/profile/controllers/profile_controller.dart';

class ControllerBinder extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PlantsTabBarController>(
      () => PlantsTabBarController(),
      fenix: true,
    );
    Get.lazyPut<AllEventController>(() => AllEventController(), fenix: true);
    Get.lazyPut<AuthController>(() => AuthController(), fenix: true);
    // MyEventController
    Get.lazyPut<MyEventController>(() => MyEventController(), fenix: true);

    Get.lazyPut<InviteEventController>(
      () => InviteEventController(),
      fenix: true,
    );
    Get.lazyPut<GoingSoonControllers>(
      () => GoingSoonControllers(),
      fenix: true,
    );
    Get.lazyPut<CancelledControllers>(
      () => CancelledControllers(),
      fenix: true,
    );
    Get.lazyPut<HistoryControllars>(() => HistoryControllars(), fenix: true);
    Get.lazyPut<ContactTabBarController>(
      () => ContactTabBarController(),
      fenix: true,
    );
    Get.lazyPut<ForgotPasswordOtpController>(
      () => ForgotPasswordOtpController(),
      fenix: true,
    );
    Get.lazyPut<CheckboxControllerlogin>(
      () => CheckboxControllerlogin(),
      fenix: true,
    );
    Get.lazyPut<OtpController>(() => OtpController(), fenix: true);
    Get.lazyPut<CheckboxControllersignin>(
      () => CheckboxControllersignin(),
      fenix: true,
    );
    Get.lazyPut<ContactsController>(() => ContactsController(), fenix: true);
    Get.lazyPut<PlanTypeController>(() => PlanTypeController(), fenix: true);
    Get.lazyPut<DetailsScreenController>(
      () => DetailsScreenController(),
      fenix: true,
    );
    Get.lazyPut<incoming_requst_Contacts_Controller>(
      () => incoming_requst_Contacts_Controller(),
      fenix: true,
    );
    Get.lazyPut<AllMyContactController>(
      () => AllMyContactController(),
      fenix: true,
    );
    Get.lazyPut<AutoCancleCounterController>(
      () => AutoCancleCounterController(),
      fenix: true,
    );
    Get.lazyPut<InviteUserController>(
      () => InviteUserController(),
      fenix: true,
    );
    Get.lazyPut<ProfileController>(() => ProfileController(), fenix: true);
    Get.lazyPut<NotificationController>(
      () => NotificationController(),
      fenix: true,
    );
    Get.lazyPut<DateTimeController>(() => DateTimeController(), fenix: true);
    Get.lazyPut<CreatePlanDateTimeController>(
      () => CreatePlanDateTimeController(),
      fenix: true,
    );
  }
}
