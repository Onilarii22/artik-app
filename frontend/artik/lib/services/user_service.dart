import 'package:artik/app/app.logger.dart';
import 'package:artik/core/data/models/user/user.dart';
import 'package:hive/hive.dart';
import 'package:stacked/stacked.dart';

import '../core/helpers/db_helpers.dart';

class UserService with ListenableServiceMixin {
  final ReactiveValue<User?> _user = ReactiveValue<User?>(
      Hive.box(DbConstants.authBox)
          .get(DbConstants.currentUser, defaultValue: null));
  User? get user => _user.value;

  final _logger = getLogger("UserService");

  Future<void> initWatcher() async {
    Hive.box(DbConstants.authBox)
        .watch(key: DbConstants.currentUser)
        .listen((event) {
      _logger.i("initWatcher: $event");
      if (event.value == null) {
        _user.value = null;
        return;
      }
      _user.value = event.value as User;
    });
  }

  UserService() {
    listenToReactiveValues([_user]);
  }

  Future<void> init() async {
    await initWatcher();
  }
}
