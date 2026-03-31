import 'package:flutter/material.dart';
import '../data/services/teacher_service.dart';

class TeacherProvider extends ChangeNotifier {
  final TeacherService _service = TeacherService();

  dynamic teacherProfile;
  List<dynamic> todayBirthdays = [];
  List<dynamic> upcomingBirthdays = [];
  List<dynamic> birthdaysIn3Days = [];
  dynamic monthSummary;

  bool isLoading = false;
  String? errorMessage;

  void _start() {
    isLoading = true;
    notifyListeners();
  }

  void _end() {
    isLoading = false;
    notifyListeners();
  }

  Future<void> loadProfile() async {
    _start();
    final res = await _service.getProfile();
    if (res.success) teacherProfile = res.data;
    _end();
  }

  Future<void> loadTodayBirthdays() async {
    _start();
    final res = await _service.getTodayBirthdays();
    if (res.success) todayBirthdays = res.data;
    _end();
  }

  Future<void> loadUpcomingBirthdays() async {
    _start();
    final res = await _service.getUpcomingBirthdays();
    if (res.success) upcomingBirthdays = res.data;
    _end();
  }

  Future<void> loadBirthdaysIn3Days() async {
    _start();
    final res = await _service.getBirthdaysIn3Days();
    if (res.success) birthdaysIn3Days = res.data;
    _end();
  }

  Future<void> loadMonthSummary() async {
    _start();
    final res = await _service.getMonthSummary();
    if (res.success) monthSummary = res.data;
    _end();
  }
}