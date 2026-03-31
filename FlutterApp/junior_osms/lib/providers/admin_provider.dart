import 'package:flutter/material.dart';
import '../data/services/admin_service.dart';

class AdminProvider extends ChangeNotifier {
  final AdminService _service = AdminService();

  bool isLoading = false;
  String? errorMessage;

  dynamic schoolInfo;
  dynamic schoolStats;
  List<dynamic> userList    = [];
  List<dynamic> studentList = [];

  void _start() {
    isLoading    = true;
    errorMessage = null;
    notifyListeners();
  }

  void _end() {
    isLoading = false;
    notifyListeners();
  }

  Future<void> loadSchoolInfo() async {
    _start();
    final res = await _service.getSchoolInfo();
    if (res.success) schoolInfo = res.data;
    else errorMessage = res.message;
    _end();
  }

  Future<void> loadStats() async {
    _start();
    final res = await _service.getStats();
    if (res.success) schoolStats = res.data;
    else errorMessage = res.message;
    _end();
  }

  Future<void> loadUsers() async {
    _start();
    final res = await _service.getUsers();
    if (res.success) userList = res.data ?? [];
    else errorMessage = res.message;
    _end();
  }

  Future<void> loadStudents() async {
    _start();
    final res = await _service.getStudents();
    if (res.success) studentList = res.data ?? [];
    else errorMessage = res.message;
    _end();
  }

  Future<void> searchUsers(String q) async {
    _start();
    final res = await _service.searchUsers(q);
    if (res.success) userList = res.data ?? [];
    else errorMessage = res.message;
    _end();
  }

  Future<String?> createTeacher(Map<String, dynamic> data) async {
    _start();
    final res = await _service.createTeacher(data);
    _end();
    if (res.success) return res.data?['teacherId']?.toString();
    errorMessage = res.message;
    return null;
  }

  Future<String?> createParent(Map<String, dynamic> data) async {
    _start();
    final res = await _service.createParent(data);
    _end();
    if (res.success) return res.data?['parentId']?.toString();
    errorMessage = res.message;
    return null;
  }

  Future<String?> registerStudent(Map<String, dynamic> data) async {
    _start();
    final res = await _service.registerStudent(data);
    _end();
    if (res.success) return res.data?['studentId']?.toString();
    errorMessage = res.message;
    return null;
  }

  Future<void> linkStudentToParent(Map<String, dynamic> data) async {
    _start();
    await _service.linkStudent(data);
    _end();
  }

  Future<bool> updateSchoolInfo(Map<String, dynamic> data) async {
    _start();
    final res = await _service.updateSchool(data);
    _end();
    if (res.success) {
      // Refresh school info after update
      await loadSchoolInfo();
      return true;
    }
    errorMessage = res.message;
    return false;
  }
}