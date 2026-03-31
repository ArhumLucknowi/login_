import '../models/api_response.dart';
import 'api_service.dart';

class AuthService {
  final ApiService _api = ApiService();

  Future<ApiResponse> loginAsync(
      String userId, String password, String userType) async {
    return await _api.post('/auth/login', {
      "userId": userId,
      "password": password,
      "userType": userType,
    });
  }

  Future<ApiResponse> requestOtpAsync(String userId) async {
    return await _api.post('/auth/forgot/request-otp', {
      "userId": userId,
    });
  }

  Future<ApiResponse> verifyOtpAsync(String userId, String otp) async {
    return await _api.post('/auth/forgot/verify-otp', {
      "userId": userId,
      "otp": otp,
    });
  }

  Future<ApiResponse> resetPasswordAsync(
      String userId, String otp, String newPassword) async {
    return await _api.post('/auth/forgot/reset', {
      "userId": userId,
      "otp": otp,
      "newPassword": newPassword,
    });
  }

  Future<ApiResponse> logoutAsync(String userId) async {
    return await _api.post('/auth/logout', {
      "userId": userId,
    });
  }
}