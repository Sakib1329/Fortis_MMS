import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../domain/entities/user_entity.dart';

part 'login_response_model.freezed.dart';
part 'login_response_model.g.dart';

@freezed
class LoginResponseModel with _$LoginResponseModel {
  const factory LoginResponseModel({
    @JsonKey(name: 'UserID') int? userId,
    @JsonKey(name: 'Username') String? username,
    @JsonKey(name: 'UserFullname') String? userFullname,
    @JsonKey(name: 'Designation') String? designation,
    @JsonKey(name: 'Email') String? email,
    @JsonKey(name: 'Mobile') String? mobile,
    @JsonKey(name: 'UserPhotoPath') String? userPhotoPath,
    @JsonKey(name: 'EmployeeID') int? employeeId,
    @JsonKey(name: 'Status') @Default(false) bool status,
    @JsonKey(name: 'Token') String? token,
    @JsonKey(name: 'Expire') String? expire,
    @JsonKey(name: 'RoleID') int? roleId,
    @JsonKey(name: 'RoleName') String? roleName,
    @JsonKey(name: 'BusinessZoneID') int? businessZoneId,
    @JsonKey(name: 'BusinessZoneName') String? businessZoneName,
    @JsonKey(name: 'Error') String? error,
    @JsonKey(name: 'RefreshToken') String? refreshToken,
    @JsonKey(name: 'RefreshExpire') String? refreshExpire,

  }) = _LoginResponseModel;

  const LoginResponseModel._();

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseModelFromJson(json);

  UserEntity toEntity() => UserEntity(
        userId: userId ?? 0,
        username: username ?? '',
        fullName: userFullname ?? '',
        designation: designation ?? '',
        email: email ?? '',
        mobile: mobile ?? '',
        photoPath: userPhotoPath ?? '',
        employeeId: employeeId ?? 0,
        token: token ?? '',
        refreshToken: refreshToken ?? '',
        roleId: roleId ?? 0,
        roleName: roleName ?? '',
        businessZoneId: businessZoneId ?? 0,
        businessZoneName: businessZoneName ??'',
      );
}
