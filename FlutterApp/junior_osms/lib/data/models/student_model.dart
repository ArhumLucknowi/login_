class StudentModel {
  final String studentId;
  final String fullName;
  final String className;
  final String section;
  final DateTime dob;

  StudentModel({
    required this.studentId,
    required this.fullName,
    required this.className,
    required this.section,
    required this.dob,
  });

  factory StudentModel.fromJson(Map<String, dynamic> json) {
    return StudentModel(
      studentId: json['studentId'] ?? '',
      fullName: json['fullName'] ?? '',
      className: json['className'] ?? '',
      section: json['section'] ?? '',
      // json['dob'] — DB column is DateOfBirth, API returns 'dateOfBirth' in camelCase
      // Using null safety with fallback to avoid crash if field is missing
      dob: DateTime.parse(json['dateOfBirth'] ?? json['dob'] ?? DateTime.now().toIso8601String()),
    );
  }

  Map<String, dynamic> toJson() => {
        'studentId': studentId,
        'fullName': fullName,
        'className': className,
        'section': section,
        'dateOfBirth': dob.toIso8601String(),
      };
}
