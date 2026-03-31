import 'package:flutter/material.dart';
import '../data/services/parent_service.dart';
import '../data/models/student_model.dart';

class ParentProvider extends ChangeNotifier {
  final ParentService _service = ParentService();

  dynamic parentProfile;
  List<StudentModel> children = [];
  StudentModel? selectedChild;

  bool isChildBirthdayToday = false;

  List<dynamic> todayBirthdays = [];
  List<dynamic> upcomingBirthdays = [];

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
    if (res.success) parentProfile = res.data;
    _end();
  }

  Future<void> loadChildren() async {
    _start();
    final res = await _service.getChildren();

    if (res.success) {
      children = (res.data as List)
          .map((e) => StudentModel.fromJson(e))
          .toList();

      if (children.isNotEmpty) {
        selectedChild = children.first;
      }
    }

    _end();
  }

  void selectChild(StudentModel student) {
    selectedChild = student;
    notifyListeners();
  }

  Future<void> checkChildBirthday() async {
    final res = await _service.checkChildBirthday();
    if (res.success) {
      isChildBirthdayToday = res.data == true;
      notifyListeners();
    }
  }

  Future<void> loadTodayBirthdays() async {
    final res = await _service.getTodayBirthdays();
    if (res.success) todayBirthdays = res.data;
    notifyListeners();
  }

  Future<void> loadUpcomingBirthdays() async {
    final res = await _service.getUpcomingBirthdays();
    if (res.success) upcomingBirthdays = res.data;
    notifyListeners();
  }
}