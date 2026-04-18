import 'package:flutter/foundation.dart';
import 'package:lawyer_app/services/auth_services.dart';

import '../services/lawyer_login_preferences_services.dart';

class ClientAuthProvider with ChangeNotifier {
  final AuthService _authService = AuthService();
  final SharedPreferencesService _prefsService = SharedPreferencesService();

  bool _isLoading = false;
  bool _isLoggedIn = false;
  Map<String, dynamic>? _currentClient;
  String? _errorMessage;

  bool get isLoading => _isLoading;
  bool get isLoggedIn => _isLoggedIn;
  Map<String, dynamic>? get currentClient => _currentClient;
  String? get errorMessage => _errorMessage;

  // Initialize auth state
  Future<void> initialize() async {
    _isLoading = true;
    notifyListeners();

    try {
      // Check SharedPreferences first for client
      if (_prefsService.isUserTypeLoggedIn('client')) {
        // Check Firebase auth state as well
        final clientData = await _authService.getCurrentClientData();
        if (clientData != null) {
          _currentClient = clientData;
          _isLoggedIn = true;
          _saveLoginState(); // Ensure state is saved
        } else {
          // Firebase auth doesn't have user, but SharedPreferences says logged in
          await _prefsService.logout();
        }
      } else {
        // Check if user is already logged in Firebase (for first-time users)
        final userData = await _authService.getCurrentUserData();
        if (userData != null && userData['userType'] == 'client') {
          _currentClient = userData;
          _isLoggedIn = true;
          _saveLoginState(); // Save to SharedPreferences
        } else if (_prefsService.isLoggedIn) {
          // Another user type is logged in, logout
          await _prefsService.logout();
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print('Client Auth initialization error: $e');
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Save login state to SharedPreferences
  void _saveLoginState() {
    _prefsService.setLogin(
      true,
      userType: 'client',
      email: _currentClient?['email'],
    );
    if (_currentClient != null) {
      _prefsService.saveUserData(_currentClient!);
    }
  }

  // Client Sign Up
  Future<bool> clientSignUp({
    required String name,
    required String email,
    required String password,
    required String phone,
    required String age,
    required String country,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final error = await _authService.clientSignUp(
        name: name,
        email: email,
        password: password,
        phone: phone,
        age: age,
        country: country,
      );

      if (error != null) {
        _errorMessage = error;
        _isLoading = false;
        notifyListeners();
        return false;
      }

      // Get the newly created client data
      final clientData = await _authService.getCurrentClientData();
      if (clientData != null) {
        _currentClient = clientData;
        _isLoggedIn = true;
        _saveLoginState(); // Save to SharedPreferences
      }

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Client Sign In
  Future<bool> clientSignIn(String email, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final error = await _authService.clientSignIn(email, password);

      if (error != null) {
        _errorMessage = error;
        _isLoading = false;
        notifyListeners();
        return false;
      }

      // Get client data after successful login
      final clientData = await _authService.getCurrentClientData();
      if (clientData != null) {
        _currentClient = clientData;
        _isLoggedIn = true;
        _saveLoginState(); // Save to SharedPreferences
      }

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> signOut() async {
    _isLoading = true;
    notifyListeners();

    try {
      await _authService.signOut();
      await _prefsService.logout(); // Clear SharedPreferences
      _isLoggedIn = false;
      _currentClient = null;
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Reset Password
  Future<bool> resetPassword(String email) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final error = await _authService.resetPassword(email);

      if (error != null) {
        _errorMessage = error;
        _isLoading = false;
        notifyListeners();
        return false;
      }

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}