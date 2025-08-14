import 'package:json_annotation/json_annotation.dart';

part 'paginated_data.g.dart';

@JsonSerializable(explicitToJson: true, genericArgumentFactories: true)
class PaginatedData<T> {
  final List<T> values;
  final int count;

  PaginatedData({required this.values, required this.count});

  Map<String, dynamic> toJson() =>
      _$PaginatedDataToJson(this, (value) => value);

  factory PaginatedData.fromJson(
          Map<String, dynamic> json, T Function(Object?) fromJson) =>
      _$PaginatedDataFromJson(json, fromJson);
}
