class UserModel {
  final String userId;
  final String fullName;
  final String? email;   // FIX: Made nullable — API can return null for these fields
  final String? phone;   // FIX: Made nullable — API can return null for these fields
  final String userType;
  final String schoolId;

  UserModel({
    required this.userId,
    required this.fullName,
    this.email,
    this.phone,
    required this.userType,
    required this.schoolId,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      userId: json['userId'] ?? '',
      fullName: json['fullName'] ?? '',
      email: json['email'],
      phone: json['phone'],
      userType: json['userType'] ?? '',
      schoolId: json['schoolId'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'userId': userId,
        'fullName': fullName,
        'email': email,
        'phone': phone,
        'userType': userType,
        'schoolId': schoolId,
      };
}
