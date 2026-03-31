import '../models/api_response.dart';
import 'api_service.dart';

class ParentService {
  final ApiService _api = ApiService();

  // FIX: Was '/parent/profile' — that endpoint does not exist.
  // Profile for all roles is served by ProfileController at '/users/profile'
  Future<ApiResponse> getProfile() =>
      _api.get('/users/profile');

  Future<ApiResponse> getChildren() =>
      _api.get('/parent/children');

  Future<ApiResponse> checkChildBirthday() =>
      _api.get('/parent/birthdays/child');

  Future<ApiResponse> getTodayBirthdays() =>
      _api.get('/parent/birthdays/today');

  Future<ApiResponse> getUpcomingBirthdays() =>
      _api.get('/parent/birthdays/upcoming');
}
