class UserEntity {
  final int userId;
  final String username;
  final String fullName;
  final String designation;
  final String email;
  final String mobile;
  final String photoPath;
  final int employeeId;
  final String token;
  final String refreshToken;
  final int roleId;
  final String roleName;
  final int businessZoneId;
  final String businessZoneName;

  const UserEntity({
    required this.userId,
    required this.username,
    required this.fullName,
    required this.designation,
    required this.email,
    required this.mobile,
    required this.photoPath,
    required this.employeeId,
    required this.token,
    required this.refreshToken,
    required this.roleId,
    required this.roleName,
    required this.businessZoneId,
    required this.businessZoneName,
  });

  Map<String, dynamic> toJson() => {
        'userId': userId,
        'username': username,
        'fullName': fullName,
        'designation': designation,
        'email': email,
        'mobile': mobile,
        'photoPath': photoPath,
        'employeeId': employeeId,
        'token': token,
        'refreshToken': refreshToken,
        'roleId': roleId,
        'roleName': roleName,
        'businessZoneId': businessZoneId,
        'businessZoneName': businessZoneName,
      };

  factory UserEntity.fromJson(Map<String, dynamic> json) => UserEntity(
        userId: json['userId'] as int,
        username: json['username'] as String,
        fullName: json['fullName'] as String,
        designation: json['designation'] as String,
        email: json['email'] as String,
        mobile: json['mobile'] as String,
        photoPath: json['photoPath'] as String,
        employeeId: json['employeeId'] as int,
        token: json['token'] as String,
        refreshToken: json['refreshToken'] as String,
        roleId: json['roleId'] as int? ?? 0,
        roleName: json['roleName'] as String,
        businessZoneId: json['businessZoneId'] as int? ?? 0,
        businessZoneName: json['businessZoneName'] as String? ?? '',
      );

  @override
  String toString() {
    return 'UserEntity(fullName: $fullName, designation: $designation, role: $roleName)';
  }
}

