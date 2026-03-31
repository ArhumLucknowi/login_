class AppDateUtils {
  static String formatDate(DateTime date) {
    return "${_month(date.month)} ${date.day}, ${date.year}";
  }

  static String formatShortDate(DateTime date) {
    return "${date.day} ${_monthShort(date.month)}";
  }

  static int daysUntilBirthday(DateTime dob) {
    final now = DateTime.now();
    DateTime next = DateTime(now.year, dob.month, dob.day);

    if (next.isBefore(now)) {
      next = DateTime(now.year + 1, dob.month, dob.day);
    }

    return next.difference(now).inDays;
  }

  static bool isBirthdayToday(DateTime dob) {
    final now = DateTime.now();
    return now.day == dob.day && now.month == dob.month;
  }

  static int ageFromDob(DateTime dob) {
    final now = DateTime.now();
    int age = now.year - dob.year;

    if (now.month < dob.month ||
        (now.month == dob.month && now.day < dob.day)) {
      age--;
    }

    return age;
  }

  static String timeBasedGreeting() {
    final h = DateTime.now().hour;
    if (h < 12) return "Good Morning";
    if (h < 17) return "Good Afternoon";
    return "Good Evening";
  }

  static String _month(int m) {
    const months = [
      "", "January", "February", "March", "April", "May", "June",
      "July", "August", "September", "October", "November", "December"
    ];
    return months[m];
  }

  static String _monthShort(int m) {
    const months = [
      "", "Jan", "Feb", "Mar", "Apr", "May", "Jun",
      "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"
    ];
    return months[m];
  }
}