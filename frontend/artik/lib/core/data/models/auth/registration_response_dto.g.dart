// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'registration_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RegistrationResponseDto _$RegistrationResponseDtoFromJson(
        Map<String, dynamic> json) =>
    RegistrationResponseDto(
      userId: json['userId'] as String,
      token: json['token'] as String,
    );

Map<String, dynamic> _$RegistrationResponseDtoToJson(
        RegistrationResponseDto instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'token': instance.token,
    };
