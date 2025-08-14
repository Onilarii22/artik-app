import 'package:json_annotation/json_annotation.dart';

part 'service.g.dart';

@JsonSerializable(explicitToJson: true)
class Service {
  final String name;
  final int price;
  final int discount;
  final String categoryId;

  Service({
    required this.name,
    required this.price,
    required this.discount,
    required this.categoryId,
  });

  factory Service.fromJson(Map<String, dynamic> json) =>
      _$ServiceFromJson(json);

  Map<String, dynamic> toJson() => _$ServiceToJson(this);
}
