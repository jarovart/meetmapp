class RouteConfig {
  static const String homePageUrl = "/";
  static const String mapUrl = "/map";
  static const String locationListUrl = "/locationlist";
  static const String locationUrl = "/location/:locationId";
  static const String createLocationUrl = "/createLocation";
  static const String myLocationsUrl = "/my-locations";
  static const String userListUrl = "/userlist";
  static const String profileUrl = "/profile/:username";
  static const String myProfileUrl = "/myprofile";
  static const String editUrl = "/edit";
  static const String loginUrl = "/login";
  static const String registerUrl = "/register";
  static const String sendRegisterEmailUrl = "/sendregisteremail";
  static const String verifyRegisterEmailUrl = "/verifyemail";
  static const String forgotPasswordUrl = "/forgotpassword";
  static const String resetPasswordUrl = "/resetpassword";
  static const String settingsUrl = "/settings";
  static const String supportUrl = "/support";
  static const String infoUrl = "/info";
  static const String friendsUrl = '/friends';
  static const String editProfileUrl = '/myprofile/edit';

  // ─────────────────────────────────────────────
  // Testing Section
  // ─────────────────────────────────────────────
  static const String testShowModalUrl = "/test-showmodal";
  static const String testSliderGps = "/test-slidergps";

  // ─────────────────────────────────────────────
  // STATE
  // ─────────────────────────────────────────────

  static String getProfileUrl(String username) =>
      profileUrl.replaceFirst(':username', username);

  static String getProfileEditUrl(String username) =>
      profileUrl.replaceFirst(':username', username) + editUrl;

  static String getLocationUrl(int locationId) =>
      locationUrl.replaceFirst(':locationId', locationId.toString());

  static String getLocationEditUrl(int locationId) =>
      locationUrl.replaceFirst(':locationId', locationId.toString()) + editUrl;

  static String getLoginUrlWithRedirect(String redirect) =>
      Uri(path: loginUrl, queryParameters: {'redirect': redirect}).toString();

  static String? getRedirectUrlFromLogin(Uri uri) {
    final redirect = uri.queryParameters['redirect'];
    return (redirect != null && redirect.isNotEmpty)
        ? Uri.decodeComponent(redirect)
        : null;
  }

  static String getLocationCreateUrl({
    required double lat,
    required double lng,
  }) => '$createLocationUrl?lat=$lat&lng=$lng';
}
