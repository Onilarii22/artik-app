// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LoginResponseDto _$LoginResponseDtoFromJson(Map<String, dynamic> json) =>
    LoginResponseDto(
      accessToken: json['accesToken'] as String,
      refreshToken: json['refreshToken'] as String,
      userId: json['userId'] as String,
      role: $enumDecode(_$UserRoleEnumMap, json['role']),
    );

Map<String, dynamic> _$LoginResponseDtoToJson(LoginResponseDto instance) =>
    <String, dynamic>{
      'accesToken': instance.accessToken,
      'refreshToken': instance.refreshToken,
      'userId': instance.userId,
      'role': _$UserRoleEnumMap[instance.role]!,
    };

const _$UserRoleEnumMap = {
  UserRole.CLIENT: 'CLIENT',
  UserRole.SUPERADMIN: 'SUPERADMIN',
  UserRole.ARTISAN: 'ARTISAN',
};
