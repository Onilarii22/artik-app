import 'package:artik/core/data/models/core/category.dart';
import 'package:stacked/stacked.dart';

import '../app/app.locator.dart';
import '../app/app.logger.dart';
import '../core/api/local/local_client.dart';
import '../core/api/remote/api_client.dart';

class CategoryService with ListenableServiceMixin {
  final _logger = getLogger("CategoryService");

  final _client = locator<LocalClient>().localService();
  final _remoteClient = locator<ApiClient>().appService();

  final ReactiveValue<bool> _isLoading = ReactiveValue<bool>(false);
  bool get isLoading => _isLoading.value;

  final ReactiveValue<List<Category>> _categories =
      ReactiveValue<List<Category>>([]);
  List<Category> get categories => _categories.value;

  CategoryService() {
    listenToReactiveValues([
      _isLoading,
      _categories,
    ]);
  }

  Future<void> init() async {
    _logger.i("Loading categories");
    final localCategories = await _client.getCategories();
    _logger.i("localCategories: ${localCategories.length}");

    if (localCategories.isEmpty) {
      await _fetchRemoteCategories(silent: false);
    } else {
      _categories.value = localCategories;
      await _fetchRemoteCategories(silent: true);
    }
  }

  Future<void> _fetchRemoteCategories({bool silent = false}) async {
    try {
      if (!silent) _isLoading.value = true;
      final response = await _remoteClient.getCategories();
      await _client.saveCategories(response.values);
      _categories.value = response.values;
    } catch (e) {
      _logger.e(e);
    } finally {
      if (!silent) _isLoading.value = false;
    }
  }
}
