import 'package:json_annotation/json_annotation.dart';

part 'registration_response_dto.g.dart';

@JsonSerializable(explicitToJson: true)
class RegistrationResponseDto {
  String userId, token;

  RegistrationResponseDto({required this.userId, required this.token});

  factory RegistrationResponseDto.fromJson(Map<String, dynamic> json) =>
      _$RegistrationResponseDtoFromJson(json);
  Map<String, dynamic> toJson() => _$RegistrationResponseDtoToJson(this);
}
