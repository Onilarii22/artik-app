// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'registration_payload_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RegistrationPayloadDto _$RegistrationPayloadDtoFromJson(
        Map<String, dynamic> json) =>
    RegistrationPayloadDto(
      firstname: json['firstname'] as String,
      lastname: json['lastname'] as String,
      role: json['role'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String?,
      npi: json['npi'] as String?,
      description: json['description'] as String?,
      categoryId: json['categoryId'] as String?,
      location: json['location'] as String?,
      rccm: json['rccm'] as String?,
    );

Map<String, dynamic> _$RegistrationPayloadDtoToJson(
        RegistrationPayloadDto instance) =>
    <String, dynamic>{
      'firstname': instance.firstname,
      'lastname': instance.lastname,
      'role': instance.role,
      'email': instance.email,
      'phone': instance.phone,
      'npi': instance.npi,
      'description': instance.description,
      'categoryId': instance.categoryId,
      'location': instance.location,
      'rccm': instance.rccm,
    };
