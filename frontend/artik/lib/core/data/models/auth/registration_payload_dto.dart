import 'package:json_annotation/json_annotation.dart';

part 'registration_payload_dto.g.dart';

@JsonSerializable(explicitToJson: true)
class RegistrationPayloadDto {
  final String firstname;
  final String lastname;
  final String role;
  final String email;
  final String? phone;
  final String? npi;
  final String? description;
  final String? categoryId;
  final String? location;
  final String? rccm;

  RegistrationPayloadDto({
    required this.firstname,
    required this.lastname,
    required this.role,
    required this.email,
    this.phone,
    this.npi,
    this.description,
    this.categoryId,
    this.location,
    this.rccm,
  });

  factory RegistrationPayloadDto.client({
    required String firstname,
    required String lastname,
    required String phone,
    required String email,
  }) =>
      RegistrationPayloadDto(
        firstname: firstname,
        lastname: lastname,
        phone: phone,
        role: "CLIENT",
        email: email,
      );

  factory RegistrationPayloadDto.artisan({
    required String firstname,
    required String lastname,
    required String phone,
    required String email,
    required String npi,
    required String description,
    required String categoryId,
    required String location,
    required String rccm,
  }) =>
      RegistrationPayloadDto(
        firstname: firstname,
        lastname: lastname,
        phone: phone,
        role: "ARTISAN",
        email: email,
        npi: npi,
        description: description,
        categoryId: categoryId,
        location: location,
        rccm: rccm,
      );

  factory RegistrationPayloadDto.fromJson(Map<String, dynamic> json) =>
      _$RegistrationPayloadDtoFromJson(json);
  Map<String, dynamic> toJson() => _$RegistrationPayloadDtoToJson(this);
}
