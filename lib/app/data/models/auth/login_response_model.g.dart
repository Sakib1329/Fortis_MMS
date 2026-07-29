// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LoginResponseModelImpl _$$LoginResponseModelImplFromJson(
  Map<String, dynamic> json,
) => _$LoginResponseModelImpl(
  userId: (json['UserID'] as num?)?.toInt(),
  username: json['Username'] as String?,
  userFullname: json['UserFullname'] as String?,
  designation: json['Designation'] as String?,
  email: json['Email'] as String?,
  mobile: json['Mobile'] as String?,
  userPhotoPath: json['UserPhotoPath'] as String?,
  employeeId: (json['EmployeeID'] as num?)?.toInt(),
  status: json['Status'] as bool? ?? false,
  token: json['Token'] as String?,
  expire: json['Expire'] as String?,
  roleId: (json['RoleID'] as num?)?.toInt(),
  roleName: json['RoleName'] as String?,
  businessZoneId: (json['BusinessZoneID'] as num?)?.toInt(),
  businessZoneName: json['BusinessZoneName'] as String?,
  error: json['Error'] as String?,
  refreshToken: json['RefreshToken'] as String?,
  refreshExpire: json['RefreshExpire'] as String?,
);

Map<String, dynamic> _$$LoginResponseModelImplToJson(
  _$LoginResponseModelImpl instance,
) => <String, dynamic>{
  'UserID': instance.userId,
  'Username': instance.username,
  'UserFullname': instance.userFullname,
  'Designation': instance.designation,
  'Email': instance.email,
  'Mobile': instance.mobile,
  'UserPhotoPath': instance.userPhotoPath,
  'EmployeeID': instance.employeeId,
  'Status': instance.status,
  'Token': instance.token,
  'Expire': instance.expire,
  'RoleID': instance.roleId,
  'RoleName': instance.roleName,
  'BusinessZoneID': instance.businessZoneId,
  'BusinessZoneName': instance.businessZoneName,
  'Error': instance.error,
  'RefreshToken': instance.refreshToken,
  'RefreshExpire': instance.refreshExpire,
};
