import 'package:json_annotation/json_annotation.dart';

part 'service_response.g.dart';

@JsonSerializable(explicitToJson: true)
class ServiceResponse {
  String id;
  String name;
  int price;
  int discount;
  String categoryId;
  String artisanId;
  DateTime createdAt;
  DateTime updatedAt;
  DateTime? deletedAt;

  ServiceResponse({
    required this.id,
    required this.name,
    required this.price,
    required this.discount,
    required this.categoryId,
    required this.artisanId,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });

  factory ServiceResponse.fromJson(Map<String, dynamic> json) =>
      _$ServiceResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ServiceResponseToJson(this);
}
