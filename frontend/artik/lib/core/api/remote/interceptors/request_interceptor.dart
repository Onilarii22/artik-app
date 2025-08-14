import 'dart:async';

import 'package:dio/dio.dart';
import 'package:hive/hive.dart';

import '../../../../app/app.logger.dart';
import '../../../helpers/db_helpers.dart';

class RequestInterceptor extends Interceptor {
  final logger = getLogger("RequestInterceptor");

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    String? token = Hive.box(DbConstants.authBox).get(DbConstants.token);

    options.headers = {
      "Content-Type": "application/json",
      "Accept": "application/json",
    };

    if (token != null) {
      options.headers["Authorization"] = "Bearer $token";
    }

    return handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) async {
    return handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    handler.next(err);
  }

  Future<void> logOut() async {
    /*
    final repository = AuthRepository();

    AuthResponse? existingAuthResponse =
        Hive.box(DbConstants.authBox).get(DbConstants.authResponse);

    await repository.logout();

    final currentRoute = locator<NavigationService>().currentRoute;
    if (currentRoute != Routes.onboardingView) {
      locator<NavigationService>().clearStackAndShow(Routes.onboardingView);
    }

    if (existingAuthResponse != null) {
      locator<ToastService>().showNotification(
        type: ToastificationType.error,
        message: AppLocalizations.current.expired_session,
      );
    }
    */
  }

  /*
  Future<void> _safeLogout() async {
    if (_isLoggingOut) return;
    _isLoggingOut = true;
    try {
      await logOut();
    } catch (e) {
      debugPrint(e.toString());
    } finally {
      _isLoggingOut = false;
    }
  }
  */
}
