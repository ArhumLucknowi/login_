import '../models/api_response.dart';
import 'api_service.dart';

class TeacherService {
  final ApiService _api = ApiService();

  Future<ApiResponse> getTodayBirthdays() =>
      _api.get('/teacher/birthdays/today');

  Future<ApiResponse> getUpcomingBirthdays() =>
      _api.get('/teacher/birthdays/upcoming');

  // FIX: Was '/teacher/birthdays/3days' — backend route is '/teacher/birthdays/in3days'
  Future<ApiResponse> getBirthdaysIn3Days() =>
      _api.get('/teacher/birthdays/in3days');

  Future<ApiResponse> getMonthSummary() =>
      _api.get('/teacher/birthdays/summary');

  // FIX: Was '/teacher/profile' — that endpoint does not exist.
  // Profile for all roles is served by ProfileController at '/users/profile'
  Future<ApiResponse> getProfile() =>
      _api.get('/users/profile');
}
