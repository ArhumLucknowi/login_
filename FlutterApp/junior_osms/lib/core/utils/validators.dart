class Validators {
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) return "Required";
    final regex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    if (!regex.hasMatch(value)) return "Invalid email";
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.length < 8) return "Min 8 characters required";
    return null;
  }

  static String? validateRequired(String? value) {
    if (value == null || value.isEmpty) return "Required";
    return null;
  }

  static String? validatePhone(String? value) {
    if (value == null || value.length != 10) return "Invalid phone";
    return null;
  }
}