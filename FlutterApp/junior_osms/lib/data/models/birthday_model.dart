class BirthdayModel {
  final String studentId;
  final String fullName;
  final DateTime dob;

  BirthdayModel({
    required this.studentId,
    required this.fullName,
    required this.dob,
  });

  factory BirthdayModel.fromJson(Map<String, dynamic> json) {
    return BirthdayModel(
      studentId: json['studentId'] ?? '',
      fullName: json['fullName'] ?? '',
      // FIX: Was json['dob'] — API returns 'dateOfBirth' in camelCase
      dob: DateTime.parse(json['dateOfBirth'] ?? json['dob'] ?? DateTime.now().toIso8601String()),
    );
  }
}
