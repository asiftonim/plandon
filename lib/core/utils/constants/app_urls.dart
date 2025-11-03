class AppUrls {
  AppUrls._();
  //======================== base url =====================
  static const String baseUrl = 'http://206.162.244.140:5005/api/v1';

  //======================== auth url =====================
  static const String loginUrl = '$baseUrl/auth/login';
  static const String createUser = '$baseUrl/user/create-user';
  static const String otpVerify = '$baseUrl/auth/otp/verify';
  static const String resendOtp = '$baseUrl/auth/otp/send';
  static String userNameCheck(String username) =>
      '$baseUrl/user/check-username?username=$username';
  static const String resetPasword = '$baseUrl/auth/reset-password';
  //====================== profile url =====================
  static const String userProfile = '$baseUrl/user/me';
  static const String notification = '$baseUrl/notification/mynotifications';
  static const String changePassword = '$baseUrl/auth/change-password';
  static String userProfileUpdate(String id) => '$baseUrl/user/update-user/$id';

  //==================== contact =================
  static const String contactList = '$baseUrl/contacts';
  static const String incoming = '$baseUrl/contacts/incoming';
  static const String createContact = '$baseUrl/contact/create';
  static String contactUpdate(String id) => '$baseUrl/contact/update/$id';
  static String contactDelete(String id) => '$baseUrl/contact/delete/$id';
  static String accept(String id) => '$baseUrl/contacts/$id/accept';
  static String reject(String id) => '$baseUrl/contacts/$id/reject';
  static String favorite(String id) => '$baseUrl/contacts/$id/favorite';
  static String remove(String id) => '$baseUrl/contacts/$id/remove';
  static String block(String id) => '$baseUrl/contacts/$id/block';
  static String socialLogin(String id) => '$baseUrl/user/create-social-user';

  //======================= plan ===================
  static const String plansCreate = '$baseUrl/plans/new';
  static String acceptAndCancel(String eventId) =>
      '$baseUrl/plans/$eventId/rsvp';
  static String rejoin(String eventId) => '$baseUrl/plans/$eventId/rejoin';
  static String singlePlan(String eventId) => '$baseUrl/plans/$eventId';

  static String buildPlansPath({
    bool? eventsInvitedTo,
    bool? eventsCreatedByMe,
    bool? eventsAccepted,
    bool? eventsCancelled,
    bool? pastEvent,
    bool? eventsGoing,
    bool? eventsNotGoing,
  }) {
    final queryParams = <String, String>{};

    if (eventsInvitedTo != null) {
      queryParams['eventsInvitedTo'] = eventsInvitedTo.toString();
    }
    if (eventsCreatedByMe != null) {
      queryParams['eventsCreatedByMe'] = eventsCreatedByMe.toString();
    }
    if (eventsAccepted != null) {
      queryParams['eventsAccepted'] = eventsAccepted.toString();
    }
    if (eventsCancelled != null) {
      queryParams['eventsCancelled'] = eventsCancelled.toString();
    }
    if (pastEvent != null) queryParams['pastEvent'] = pastEvent.toString();
    if (eventsGoing != null) {
      queryParams['eventsGoing'] = eventsGoing.toString();
    }
    if (eventsNotGoing != null) {
      queryParams['eventsNotGoing'] = eventsNotGoing.toString();
    }

    final uri = Uri(
      path: '/plans',
      queryParameters: queryParams.isEmpty ? null : queryParams,
    );

    return baseUrl + uri.toString();
  }
}
