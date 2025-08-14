import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../../../ui/common/app_enums.dart';

part 'user.g.dart';

@HiveType(typeId: 0)
@JsonSerializable(explicitToJson: true)
class User {
  @HiveField(0)
  final String id;
  @HiveField(1)
  final String firstname;
  @HiveField(2)
  final String lastname;
  @HiveField(3)
  final String email;
  @HiveField(4)
  final String phone;
  @HiveField(5)
  final String? npi;
  @HiveField(6)
  final String? location;
  @HiveField(7)
  final String? rccm;
  @HiveField(8)
  final UserRole role;
  @HiveField(9)
  final String status;
  @HiveField(10)
  final String? categoryId;
  @HiveField(11)
  final bool emailVerified;
  @HiveField(12)
  final DateTime? emailVerifiedAt;
  @HiveField(13)
  final DateTime? createdAt;
  @HiveField(14)
  final DateTime? updatedAt;
  @HiveField(15)
  final DateTime? deletedAt;

  User({
    required this.id,
    required this.firstname,
    required this.lastname,
    required this.phone,
    required this.email,
    this.npi,
    this.location,
    this.rccm,
    required this.role,
    required this.status,
    this.categoryId,
    this.emailVerified = false,
    this.emailVerifiedAt,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  String get fullName => "$firstname $lastname";

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
  Map<String, dynamic> toJson() => _$UserToJson(this);
}
