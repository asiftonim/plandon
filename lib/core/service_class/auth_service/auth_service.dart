import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../routes/app_routes.dart';



class AuthService {
  static const String _tokenKey = 'accessToken';
  static const String _userIdKey = 'userId';
  static SharedPreferences? _preferences;

  static Future<void> init() async {
    _preferences ??= await SharedPreferences.getInstance();
  }

  static Future<void> saveAuthData(String token, String userId) async {
    await init(); // ensure _preferences initialized
    await _preferences!.setString(_tokenKey, token);
    await _preferences!.setString(_userIdKey, userId);
  }

  static String? getToken() {
    if (_preferences == null) return null;
    return _preferences!.getString(_tokenKey);
  }

  static String? getUserId() {
    if (_preferences == null) return null;
    return _preferences!.getString(_userIdKey);
  }

  static Future<void> logoutUser() async {
    await init();
    await _preferences!.remove(_tokenKey);
    await _preferences!.remove(_userIdKey);
    Get.offAllNamed(RoutePath.loginScreen);

  }

}