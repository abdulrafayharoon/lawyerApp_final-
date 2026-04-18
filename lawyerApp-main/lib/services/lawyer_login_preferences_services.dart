import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class SharedPreferencesService {
  static final SharedPreferencesService _instance = SharedPreferencesService._internal();
  factory SharedPreferencesService() => _instance;
  SharedPreferencesService._internal();

  static SharedPreferences? _prefs;

  // Keys - prefix them with user type to avoid conflicts
  static const String _isLoggedInKey = 'isLoggedIn';
  static const String _userTypeKey = 'userType';
  static const String _userDataKey = 'userData';
  static const String _emailKey = 'email';

  // Initialize
  Future<void> initialize() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Check if logged in
  bool get isLoggedIn {
    return _prefs?.getBool(_isLoggedInKey) ?? false;
  }

  // Get user type
  String? get userType {
    return _prefs?.getString(_userTypeKey);
  }

  // Get saved email
  String? get savedEmail {
    return _prefs?.getString(_emailKey);
  }

  // Set login state
  Future<void> setLogin(bool value, {String? userType, String? email}) async {
    if (_prefs != null) {
      await _prefs!.setBool(_isLoggedInKey, value);

      if (userType != null) {
        await _prefs!.setString(_userTypeKey, userType);
      }

      if (email != null) {
        await _prefs!.setString(_emailKey, email);
      }
    }
  }

  // Save user data (works for both lawyer and client)
  Future<void> saveUserData(Map<String, dynamic> data) async {
    if (_prefs != null) {
      final jsonString = json.encode(data);
      await _prefs!.setString(_userDataKey, jsonString);
    }
  }

  // Get user data
  Map<String, dynamic>? getUserData() {
    if (_prefs != null) {
      final jsonString = _prefs!.getString(_userDataKey);
      if (jsonString != null && jsonString.isNotEmpty) {
        try {
          return json.decode(jsonString) as Map<String, dynamic>;
        } catch (e) {
          print('Error decoding user data: $e');
        }
      }
    }
    return null;
  }

  // Check if specific user type is logged in
  bool isUserTypeLoggedIn(String userType) {
    return isLoggedIn && _prefs?.getString(_userTypeKey) == userType;
  }

  // Logout
  Future<void> logout() async {
    if (_prefs != null) {
      await _prefs!.remove(_isLoggedInKey);
      await _prefs!.remove(_userTypeKey);
      await _prefs!.remove(_userDataKey);
      // Optionally remove email too
      // await _prefs!.remove(_emailKey);
    }
  }

  // Clear all data
  Future<void> clearAll() async {
    if (_prefs != null) {
      await _prefs!.clear();
    }
  }
}