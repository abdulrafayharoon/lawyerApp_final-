import 'package:flutter/foundation.dart';
import 'package:lawyer_app/services/auth_services.dart';

import '../services/lawyer_login_preferences_services.dart';

class LawyerAuthProvider with ChangeNotifier {
  final AuthService _authService = AuthService();
  final SharedPreferencesService _prefsService = SharedPreferencesService();

  bool _isLoading = false;
  bool _isLoggedIn = false;
  Map<String, dynamic>? _currentLawyer;
  String? _errorMessage;

  bool get isLoading => _isLoading;
  bool get isLoggedIn => _isLoggedIn;
  Map<String, dynamic>? get currentLawyer => _currentLawyer;
  String? get errorMessage => _errorMessage;

  // Initialize auth state
  Future<void> initialize() async {
    _isLoading = true;
    notifyListeners();

    try {
      // Check SharedPreferences first for lawyer
      if (_prefsService.isUserTypeLoggedIn('lawyer')) {
        // Check Firebase auth state as well
        final lawyerData = await _authService.getCurrentLawyerData();
        if (lawyerData != null) {
          _currentLawyer = lawyerData;
          _isLoggedIn = true;
          _saveLoginState(); // Ensure state is saved
        } else {
          // Firebase auth doesn't have user, but SharedPreferences says logged in
          await _prefsService.logout();
        }
      } else {
        // Check if user is already logged in Firebase (for first-time users)
        final userData = await _authService.getCurrentUserData();
        if (userData != null && userData['userType'] == 'lawyer') {
          _currentLawyer = userData;
          _isLoggedIn = true;
          _saveLoginState(); // Save to SharedPreferences
        } else if (_prefsService.isLoggedIn) {
          // Another user type is logged in, logout
          await _prefsService.logout();
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print('Lawyer Auth initialization error: $e');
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
      userType: 'lawyer',
      email: _currentLawyer?['email'],
    );
    if (_currentLawyer != null) {
      _prefsService.saveUserData(_currentLawyer!);
    }
  }

  // Lawyer Sign Up
  Future<bool> lawyerSignUp({
    required String name,
    required String email,
    required String password,
    required String phone,
    required String barCouncilNumber,
    required String specialization,
    required String yearsOfPractice,
    String? lawFirm,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final error = await _authService.lawyerSignUp(
        name: name,
        email: email,
        password: password,
        phone: phone,
        barCouncilNumber: barCouncilNumber,
        specialization: specialization,
        yearsOfPractice: yearsOfPractice,
        lawFirm: lawFirm,
      );

      if (error != null) {
        _errorMessage = error;
        _isLoading = false;
        notifyListeners();
        return false;
      }

      // Get the newly created lawyer data
      final lawyerData = await _authService.getCurrentLawyerData();
      if (lawyerData != null) {
        _currentLawyer = lawyerData;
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

  // Lawyer Sign In
  Future<bool> lawyerSignIn(String email, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final error = await _authService.lawyerSignIn(email, password);

      if (error != null) {
        _errorMessage = error;
        _isLoading = false;
        notifyListeners();
        return false;
      }

      // Get lawyer data after successful login
      final lawyerData = await _authService.getCurrentLawyerData();
      if (lawyerData != null) {
        _currentLawyer = lawyerData;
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
      _currentLawyer = null;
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