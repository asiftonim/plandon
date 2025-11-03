
import 'package:fullp/core/extension/base_extension.dart';

import '../core/helper/shared_prefarenses_helper.dart';
import '../core/utils/constants/app_const.dart';
import '../features/authentication/forgot password/presentations/screens/Password_Changed.dart';
import '../features/authentication/forgot password/presentations/screens/creat_new_password_screen.dart';
import '../features/authentication/forgot password/presentations/screens/forgot_password_otp_screen.dart';
import '../features/authentication/forgot password/presentations/screens/reset_password.dart';
import '../features/authentication/login/presentations/screens/loging_screen.dart';
import '../features/authentication/otp/presentations/screens/otp_screen.dart';
import '../features/authentication/signup/presentations/screens/signup_screens.dart';
import '../features/contacts/contract_list/presentations/screens/contacts_list_screens.dart';
import '../features/contacts/incoming_requst/presentations/screens/incomming_requst_screen.dart';
import '../features/contacts/presentations/screens/contact_screens.dart';
import '../features/contacts/search_contact_screens/presentations/screens/search_user_screens.dart';
import '../features/nav_bar/nav_bar_screen.dart';
import '../features/notifications/presentations/screens/notifications_screen.dart';
import '../features/plans/Cancelled/presentations/screens/cancelled_event_details_screens.dart';
import '../features/plans/Cancelled/presentations/screens/cancelled_screens.dart';
import '../features/plans/History/presentations/screens/history_screens.dart';
import '../features/plans/Invites/presentations/screens/invite_event_details_screen.dart';
import '../features/plans/Invites/presentations/screens/invites_screen.dart';
import '../features/plans/all/models/event_model.dart';
import '../features/plans/all/presentations/screens/all_events_details_screen.dart';
import '../features/plans/all/presentations/screens/all_plans_screens.dart';
import '../features/plans/create_plans/presentations/screens/create_plans_screens.dart';
import '../features/plans/going soon/presentations/screens/going_soon_event_details_screen.dart';
import '../features/plans/going soon/presentations/screens/going_soon_screen.dart';
import '../features/plans/my_plans/edit/presentations/screens/my_plan_edit_screen.dart';
import '../features/plans/my_plans/presentations/screens/my_plans_event_details_screen.dart';
import '../features/profile/presentations/screens/Terms_and_conditions_screen.dart';
import '../features/profile/presentations/screens/change_password_screen.dart';
import '../features/profile/presentations/screens/community_and_guidelines_screens.dart';
import '../features/profile/presentations/screens/edit_profile_screen.dart';
import '../features/profile/presentations/screens/notifications_settings_screen.dart';
import '../features/profile/presentations/screens/privacy_amd_consent.dart';
import '../features/profile/presentations/screens/privacy_policy_screen.dart';
import '../features/report_event/presentations/report_screens.dart';
import '../features/splash/splash_screen.dart';
import 'package:go_router/go_router.dart';

class RoutePath {
  static const String basePath = '/';
  static String init = "/";
  static String loginScreen = "/loginScreen";
  static String signUpScreen = "/signUpScreen";
  static String otpScreen = "/otpScreen";
  static String resetPassword = "/resetPassword";
  static String forgotPasswordOtpScreen = "/forgotPasswordOtpScreen";
  static String creatNewPasswordScreen = "/creatNewPasswordScreen";
  static String passwordChanged = "/passwordChanged";
  static String simpleThreeTabNavBar = "/simpleThreeTabNavBar";
  static String myPlanEditScreen = "/myPlanEditScreen";
  static String contactScreens = "/contactScreens";
  static String contactsListScreens = "/contactsListScreens";
  static String incommingRequstScreen = "/incommingRequstScreen";
  static String notificationsScreen = "/notificationsScreen";
  static String allEventDetailsScreen = "/allEventDetailsScreen";
  static String eventScreen = "/eventScreen";
  static String cancelledScreens = "/cancelledScreens";
  static String cancelledEventDetailsScreen = "/cancelledEventDetailsScreen";
  static String createPlansScreens = "/createPlansScreens";
  static String goingSoonEventDetailsScreen = "/goingSoonEventDetailsScreen";
  static String goingSoonScreen = "/goingSoonScreen";
  static String historyScreens = "/historyScreens";
  static String invitesScreen = "/invitesScreen";
  static String inviteEventDetailsScreen = "/inviteEventDetailsScreen";
  static String myPlansEventDetailsScreen = "/myPlansEventDetailsScreen";
  static String reportScreens = "/reportScreens";
  static String searchUserScreens = "/searchUserScreens";
  static String editProfileScreen = "/editProfileScreen";
  static String changePasswordScreen = "/changePasswordScreen";
  static String notificationsSettingsScreen = "/notificationsSettingsScreen";
  static String privacyAmdConsent = "/privacyAmdConsent";
  static String privacyPolicyScreen = "/privacyPolicyScreen";
  static String termsAndConditionsScreen = "/termsAndConditionsScreen";
  static String communityAndGuidelinesScreens =
      "/communityAndGuidelinesScreens";
}

class AppRouter {
  static final GoRouter initRoute = GoRouter(
    initialLocation: RoutePath.init,
    debugLogDiagnostics: true,
    routes: [
      GoRoute(
        name: RoutePath.init,
        path: RoutePath.init,
        builder: (context, state) => const SplashScreen(),
        redirect: (context, state) {
          SharedPreferencesHelper preferencesHelper = SharedPreferencesHelper();
          Future.delayed(const Duration(seconds: 2), () {
            preferencesHelper.getBool(AppConstants.isLogin) == false ||
                    preferencesHelper.getBool(AppConstants.isLogin) == null
                ? AppRouter.route.replaceNamed(RoutePath.loginScreen)
                : AppRouter.route.replaceNamed(RoutePath.simpleThreeTabNavBar);
          });
          return null;
        },
      ),
      GoRoute(
        name: RoutePath.loginScreen,
        path: RoutePath.loginScreen.addBasePath,
        builder: (context, state) => LogingScreen(),
      ),
      GoRoute(
        name: RoutePath.signUpScreen,
        path: RoutePath.signUpScreen.addBasePath,
        builder: (context, state) => SignupScreens(),
      ),
      GoRoute(
        name: RoutePath.otpScreen,
        path: RoutePath.otpScreen.addBasePath,
        builder: (context, state) => OtpScreen(),
      ),
      GoRoute(
        name: RoutePath.resetPassword,
        path: RoutePath.resetPassword.addBasePath,
        builder: (context, state) => ResetPassword(),
      ),
      GoRoute(
        name: RoutePath.forgotPasswordOtpScreen,
        path: RoutePath.forgotPasswordOtpScreen.addBasePath,
        builder: (context, state) => ForgotPasswordOtpScreen(),
      ),
      GoRoute(
        name: RoutePath.creatNewPasswordScreen,
        path: RoutePath.creatNewPasswordScreen.addBasePath,
        builder: (context, state) => CreatNewPasswordScreen(),
      ),
      GoRoute(
        name: RoutePath.passwordChanged,
        path: RoutePath.passwordChanged.addBasePath,
        builder: (context, state) => PasswordChanged(),
        redirect: (context, state) {
          Future.delayed(const Duration(seconds: 4), () {
            AppRouter.route.goNamed(RoutePath.loginScreen);
          });
          return null;
        },
      ),
      GoRoute(
        name: RoutePath.simpleThreeTabNavBar,
        path: RoutePath.simpleThreeTabNavBar.addBasePath,
        builder: (context, state) => SimpleThreeTabNavBar(),
      ),
      GoRoute(
        name: RoutePath.myPlanEditScreen,
        path: RoutePath.myPlanEditScreen.addBasePath,
        builder: (context, state) => MyPlanEditScreen(),
      ),
      GoRoute(
        name: RoutePath.contactScreens,
        path: RoutePath.contactScreens.addBasePath,
        builder: (context, state) => ContactScreens(),
      ),
      GoRoute(
        name: RoutePath.contactsListScreens,
        path: RoutePath.contactsListScreens.addBasePath,
        builder: (context, state) => ContactsListScreens(),
      ),
      GoRoute(
        name: RoutePath.incommingRequstScreen,
        path: RoutePath.incommingRequstScreen.addBasePath,
        builder: (context, state) => IncommingRequstScreen(),
      ),
      GoRoute(
        name: RoutePath.notificationsScreen,
        path: RoutePath.notificationsScreen.addBasePath,
        builder: (context, state) => NotificationsScreen(),
      ),
      GoRoute(
        name: RoutePath.allEventDetailsScreen,
        path: RoutePath.allEventDetailsScreen.addBasePath,
        builder: (context, state) =>
            AllEventDetailsScreen(eventId: state.extra as String ,),
      ),
      GoRoute(
        name: RoutePath.eventScreen,
        path: RoutePath.eventScreen.addBasePath,
        builder: (context, state) => EventScreen(),
      ),
      GoRoute(
        name: RoutePath.cancelledScreens,
        path: RoutePath.cancelledScreens.addBasePath,
        builder: (context, state) => CancelledScreens(),
      ),
      GoRoute(
        name: RoutePath.cancelledEventDetailsScreen,
        path: RoutePath.cancelledEventDetailsScreen.addBasePath,
        builder: (context, state) =>
            CancelledEventDetailsScreen(event: state.extra as EventModel),
      ),
      GoRoute(
        name: RoutePath.createPlansScreens,
        path: RoutePath.createPlansScreens.addBasePath,
        builder: (context, state) => CreatePlansScreens(),
      ),
      GoRoute(
        name: RoutePath.goingSoonEventDetailsScreen,
        path: RoutePath.goingSoonEventDetailsScreen.addBasePath,
        builder: (context, state) =>
            GoingSoonEventDetailsScreen(event: state.extra as EventModel),
      ),
      GoRoute(
        name: RoutePath.goingSoonScreen,
        path: RoutePath.goingSoonScreen.addBasePath,
        builder: (context, state) => GoingSoonScreen(),
      ),
      GoRoute(
        name: RoutePath.historyScreens,
        path: RoutePath.historyScreens.addBasePath,
        builder: (context, state) => HistoryScreens(),
      ),
      GoRoute(
        name: RoutePath.invitesScreen,
        path: RoutePath.invitesScreen.addBasePath,
        builder: (context, state) => InvitesScreen(),
      ),
      GoRoute(
        name: RoutePath.inviteEventDetailsScreen,
        path: RoutePath.inviteEventDetailsScreen.addBasePath,
        builder: (context, state) =>
            InviteEventDetailsScreen(event: state.extra as EventModel),
      ),
      GoRoute(
        name: RoutePath.myPlansEventDetailsScreen,
        path: RoutePath.myPlansEventDetailsScreen.addBasePath,
        builder: (context, state) =>
            MyPlansEventDetailsScreen(event: state.extra as EventModel),
      ),
      GoRoute(
        name: RoutePath.reportScreens,
        path: RoutePath.reportScreens.addBasePath,
        builder: (context, state) => ReportScreens(),
      ),
      GoRoute(
        name: RoutePath.searchUserScreens,
        path: RoutePath.searchUserScreens.addBasePath,
        builder: (context, state) => SearchUserScreens(),
      ),
      GoRoute(
        name: RoutePath.editProfileScreen,
        path: RoutePath.editProfileScreen.addBasePath,
        builder: (context, state) => EditProfileScreen(),
      ),
      GoRoute(
        name: RoutePath.changePasswordScreen,
        path: RoutePath.changePasswordScreen.addBasePath,
        builder: (context, state) => ChangePasswordScreen(),
      ),
      GoRoute(
        name: RoutePath.notificationsSettingsScreen,
        path: RoutePath.notificationsSettingsScreen.addBasePath,
        builder: (context, state) => NotificationsSettingsScreen(),
      ),
      GoRoute(
        name: RoutePath.privacyAmdConsent,
        path: RoutePath.privacyAmdConsent.addBasePath,
        builder: (context, state) => PrivacyAmdConsent(),
      ),
      GoRoute(
        name: RoutePath.privacyPolicyScreen,
        path: RoutePath.privacyPolicyScreen.addBasePath,
        builder: (context, state) => PrivacyPolicyScreen(),
      ),
      GoRoute(
        name: RoutePath.termsAndConditionsScreen,
        path: RoutePath.termsAndConditionsScreen.addBasePath,
        builder: (context, state) => TermsAndConditionsScreen(),
      ),
      GoRoute(
        name: RoutePath.communityAndGuidelinesScreens,
        path: RoutePath.communityAndGuidelinesScreens.addBasePath,
        builder: (context, state) => CommunityAndGuidelinesScreens(),
      ),
    ],
  );

  static GoRouter get route => initRoute;
}
