import 'package:artik/core/data/models/core/category.dart';
import 'package:artik/core/data/models/user/user.dart';

import '../../../app/app.logger.dart';
import '../../helpers/db_helpers.dart';

import 'package:hive/hive.dart';

part 'local_service_impl.dart';

abstract class LocalService {
  factory LocalService() = _LocalServiceImpl;

  Future<void> saveCurrentUser(User response);
  Future<User?> getCurrentUser();
  Future<void> saveToken(String token);
  Future<String> getToken();
  Future<void> clearData();
  Future<List<Category>> getCategories();
  Future<void> saveCategories(List<Category> categories);
}
