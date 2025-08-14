part of 'local_service.dart';

class _LocalServiceImpl implements LocalService {
  final _logger = getLogger("LocalServiceImpl");

  @override
  Future<void> saveCurrentUser(User user) async {
    await Hive.box(DbConstants.authBox).delete(DbConstants.currentUser);
    await Hive.box(DbConstants.authBox).put(DbConstants.currentUser, user);
  }

  @override
  Future<void> saveToken(String token) async {
    await Hive.box(DbConstants.authBox).put(DbConstants.token, token);
  }

  @override
  Future<void> clearData() async {
    await Hive.box(DbConstants.authBox).clear();
  }

  @override
  Future<String> getToken() async {
    return await Hive.box(DbConstants.authBox).get(DbConstants.token);
  }

  @override
  Future<User?> getCurrentUser() async {
    User? user = await Hive.box(DbConstants.authBox).get(
      DbConstants.currentUser,
      defaultValue: null,
    );
    return user;
  }

  @override
  Future<List<Category>> getCategories() async {
    _logger.i("getCategories");
    final box = Hive.box<Category>(DbConstants.categoriesBox);
    if (!box.containsKey(DbConstants.categoriesBox)) {
      _logger.i("getCategories: No categories found");
      return [];
    }
    final data = box.values.toList();
    _logger.i("getCategories: ${data.length}");
    return data;
  }

  @override
  Future<void> saveCategories(List<Category> categories) async {
    await Hive.box<Category>(DbConstants.categoriesBox).addAll(categories);
  }
}
