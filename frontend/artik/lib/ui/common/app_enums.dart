// ignore_for_file: constant_identifier_names

import 'package:hive/hive.dart';
part 'app_enums.g.dart';

@HiveType(typeId: 1)
enum UserRole {
  @HiveField(0)
  CLIENT,
  @HiveField(1)
  SUPERADMIN,
  @HiveField(2)
  ARTISAN,
}
