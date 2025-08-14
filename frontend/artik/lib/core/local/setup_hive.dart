import 'package:artik/ui/common/app_enums.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart' as path;

import '../data/models/core/category.dart';
import '../data/models/user/user.dart';
import '../helpers/db_helpers.dart';

Future<void> _openBoxes() async {
  await Hive.openBox(DbConstants.authBox);
  await Hive.openBox(DbConstants.toolsBox);
  await Hive.openBox<Category>(DbConstants.categoriesBox);
}

Future setupHive() async {
  Hive.registerAdapter(UserAdapter());
  Hive.registerAdapter(UserRoleAdapter());
  Hive.registerAdapter(CategoryAdapter());

  var docsDir = await path.getApplicationDocumentsDirectory();
  var docsPath = docsDir.path;
  await Hive.initFlutter(docsPath);

  await _openBoxes();
}
