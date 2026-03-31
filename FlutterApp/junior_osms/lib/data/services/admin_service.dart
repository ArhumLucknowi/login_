import '../models/api_response.dart';
import 'api_service.dart';

class AdminService {
  final ApiService _api = ApiService();

  Future<ApiResponse> getSchoolInfo() => _api.get('/admin/school');

  Future<ApiResponse> getStats() => _api.get('/admin/stats');

  Future<ApiResponse> createTeacher(Map<String, dynamic> body) =>
      _api.post('/admin/create-teacher', body);

  Future<ApiResponse> createParent(Map<String, dynamic> body) =>
      _api.post('/admin/create-parent', body);

  Future<ApiResponse> registerStudent(Map<String, dynamic> body) =>
      _api.post('/admin/register-student', body);

  Future<ApiResponse> linkStudent(Map<String, dynamic> body) =>
      _api.post('/admin/link-parent', body);

  Future<ApiResponse> getUsers() => _api.get('/admin/users');

  Future<ApiResponse> getStudents() => _api.get('/admin/students');

  Future<ApiResponse> searchUsers(String q) =>
      _api.get('/admin/users/search?q=$q');

  Future<ApiResponse> updateSchool(Map<String, dynamic> body) =>
    _api.put('/admin/school', body);
}