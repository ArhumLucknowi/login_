class AppConstants {
  // 10.0.2.2 is the Android emulator's alias for your PC's localhost
  // For a REAL physical phone: change to your PC's local IP e.g. http://192.168.1.X:5000/api
  static const baseUrl = 'http://172.20.10.9:5000/api';

  static const appName = 'Junior OSMS';

  static const tokenKey = 'token';
  static const userTypeKey = 'userType';
  static const userIdKey = 'userId';
  static const schoolIdKey = 'schoolId';
  static const fullNameKey = 'fullName';
  static const onboardingSeenKey = 'onboardingSeen';

  static const apiTimeout = Duration(seconds: 30);
}
