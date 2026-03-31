import 'package:flutter/material.dart';
import '../data/services/auth_service.dart';
import '../data/local/secure_storage.dart';
import '../core/constants/app_constants.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();

  bool isLoading = false;
  String? errorMessage;
  bool isLoggedIn = false;

  String? currentUserId;
  String? currentUserType;
  String? currentSchoolId;
  String? currentFullName;
  String? currentEmail;
  String? currentPhone;

  String? selectedRole;

  void setSelectedRole(String role) {
    selectedRole = role;
    notifyListeners();
  }

  Future<bool> loginAsync(String userId, String password) async {
    if (selectedRole == null) return false;

    try {
      isLoading = true;
      errorMessage = null;
      notifyListeners();

      final response =
          await _authService.loginAsync(userId, password, selectedRole!);

      if (response.success) {
        final data = response.data;

        await SecureStorage.saveToken(data['token']);

        await SecureStorage.saveUserInfo({
          AppConstants.userIdKey:   data['userId']   ?? '',
          AppConstants.userTypeKey: data['userType'] ?? '',
          AppConstants.schoolIdKey: data['schoolId'] ?? '',
          AppConstants.fullNameKey: data['fullName'] ?? '',
          'email': data['email'] ?? '',
          'phone': data['phone'] ?? '',
        });

        currentUserId    = data['userId'];
        currentUserType  = data['userType'];
        currentSchoolId  = data['schoolId'];
        currentFullName  = data['fullName'];
        currentEmail     = data['email'];
        currentPhone     = data['phone'];

        isLoggedIn = true;
        return true;
      } else {
        errorMessage = response.message;
        return false;
      }
    } catch (e) {
      errorMessage = 'Something went wrong. Please try again.';
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logoutAsync() async {
    try {
      if (currentUserId != null) {
        await _authService.logoutAsync(currentUserId!);
      }
    } catch (_) {}

    await SecureStorage.clearAll();

    isLoggedIn      = false;
    currentUserId   = null;
    currentUserType = null;
    currentSchoolId = null;
    currentFullName = null;
    currentEmail    = null;
    currentPhone    = null;

    notifyListeners();
  }

  Future<void> tryAutoLogin() async {
    final token = await SecureStorage.getToken();

    if (token != null) {
      final userInfo = await SecureStorage.getUserInfo();

      currentUserId   = userInfo[AppConstants.userIdKey];
      currentUserType = userInfo[AppConstants.userTypeKey];
      currentSchoolId = userInfo[AppConstants.schoolIdKey];
      currentFullName = userInfo[AppConstants.fullNameKey];
      currentEmail    = userInfo['email'];
      currentPhone    = userInfo['phone'];

      isLoggedIn = true;
    }

    notifyListeners();
  }
}